import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { JWT } from "npm:google-auth-library@9";

// Structure of the Webhook payload from Supabase
interface WebhookPayload {
  type: "INSERT" | "UPDATE" | "DELETE";
  table: string;
  record: {
    id: string;
    title: string;
    body: string;
    target_audience: string;
    sent_by: string;
    created_at: string;
  };
  schema: "public";
}

serve(async (req) => {
  try {
    // 1. Verify this is a valid POST request
    if (req.method !== "POST") {
      return new Response("Method Not Allowed", { status: 405 });
    }

    const payload: WebhookPayload = await req.json();

    // 2. We only care about new announcements
    if (payload.type !== "INSERT" || payload.table !== "announcements") {
      return new Response("Not an announcement insertion, skipping.", { status: 200 });
    }

    const { title, body, target_audience } = payload.record;

    // 3. Initialize Supabase client
    // We use the service_role key to bypass RLS when fetching tokens
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const supabaseServiceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

    if (!supabaseUrl || !supabaseServiceKey) {
      throw new Error("Missing Supabase environment variables");
    }

    const supabase = createClient(supabaseUrl, supabaseServiceKey);

    // 4. Fetch FCM tokens based on target audience
    let query = supabase.from("fcm_tokens").select("token");
    
    // For now, our schema only has target_audience = 'all'
    // If you add user-specific audiences, you can filter here.
    if (target_audience !== "all") {
      // Example: target_audience might be a user_id
      query = query.eq("user_id", target_audience);
    }

    const { data: tokensData, error: dbError } = await query;

    if (dbError) {
      throw new Error(`Database error fetching tokens: ${dbError.message}`);
    }

    if (!tokensData || tokensData.length === 0) {
      console.log("No FCM tokens found for this audience.");
      return new Response(JSON.stringify({ success: true, message: "No tokens found" }), {
        headers: { "Content-Type": "application/json" },
        status: 200,
      });
    }

    const tokens = tokensData.map((row) => row.token);
    console.log(`Sending notification to ${tokens.length} devices.`);

    // 5. Initialize Google Auth for FCM HTTP v1 API
    const serviceAccountJson = Deno.env.get("FIREBASE_SERVICE_ACCOUNT");
    if (!serviceAccountJson) {
      throw new Error("Missing FIREBASE_SERVICE_ACCOUNT secret");
    }

    const serviceAccount = JSON.parse(serviceAccountJson);

    // Create a JWT client
    const jwtClient = new JWT({
      email: serviceAccount.client_email,
      key: serviceAccount.private_key,
      scopes: ["https://www.googleapis.com/auth/firebase.messaging"],
    });

    const tokensAuth = await jwtClient.getAccessToken();
    const accessToken = tokensAuth.token;

    if (!accessToken) {
      throw new Error("Failed to generate Google OAuth2 access token");
    }

    const projectId = serviceAccount.project_id;
    const fcmEndpoint = `https://fcm.googleapis.com/v1/projects/${projectId}/messages:send`;

    // 6. Send notifications using the HTTP v1 API
    // The HTTP v1 API only allows sending to one token per request via `message.token`.
    // (Multicast via tokens list is only available in the Admin SDK).
    // So we map over tokens and send concurrently.
    const sendPromises = tokens.map(async (token) => {
      const fcmPayload = {
        message: {
          token: token,
          notification: {
            title: title,
            body: body,
          },
          // Data payload for deep linking or background parsing
          data: {
            announcement_id: payload.record.id,
            click_action: "FLUTTER_NOTIFICATION_CLICK",
          },
        },
      };

      const response = await fetch(fcmEndpoint, {
        method: "POST",
        headers: {
          Authorization: `Bearer ${accessToken}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify(fcmPayload),
      });

      if (!response.ok) {
        const errBody = await response.text();
        console.error(`Failed to send to token ${token}:`, errBody);
        return { token, success: false, error: errBody };
      }

      const resBody = await response.json();
      return { token, success: true, response: resBody };
    });

    const results = await Promise.all(sendPromises);

    const successful = results.filter((r) => r.success).length;
    const failed = results.filter((r) => !r.success).length;

    console.log(`Delivery complete. Success: ${successful}, Failed: ${failed}`);

    // Optionally: if a token failed due to "UNREGISTERED", we could delete it from Supabase.
    // That requires parsing the error payload, which we skip for brevity here.

    return new Response(
      JSON.stringify({
        success: true,
        delivered: successful,
        failed: failed,
      }),
      {
        headers: { "Content-Type": "application/json" },
        status: 200,
      }
    );
  } catch (error) {
    console.error("Edge Function Error:", error);
    return new Response(JSON.stringify({ error: error.message }), {
      headers: { "Content-Type": "application/json" },
      status: 500,
    });
  }
});
