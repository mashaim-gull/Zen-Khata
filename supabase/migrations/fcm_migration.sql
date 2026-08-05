-- fcm_migration.sql

-- 1. Create FCM Tokens Table
CREATE TABLE fcm_tokens (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    token TEXT NOT NULL,
    platform TEXT,
    device_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, token) -- Prevent duplicate tokens for the same user
);

-- 2. Update Timestamp Trigger
CREATE TRIGGER handle_updated_at BEFORE UPDATE ON fcm_tokens
  FOR EACH ROW EXECUTE PROCEDURE moddatetime (updated_at);

-- 3. Row Level Security
ALTER TABLE fcm_tokens ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own tokens"
ON fcm_tokens FOR SELECT
USING (auth.uid() = user_id OR EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin'
));

CREATE POLICY "Users can insert their own tokens"
ON fcm_tokens FOR INSERT
WITH CHECK (auth.uid() = user_id OR EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin'
));

CREATE POLICY "Users can update their own tokens"
ON fcm_tokens FOR UPDATE
USING (auth.uid() = user_id OR EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin'
))
WITH CHECK (auth.uid() = user_id OR EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin'
));

CREATE POLICY "Users can delete their own tokens"
ON fcm_tokens FOR DELETE
USING (auth.uid() = user_id OR EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin'
));
