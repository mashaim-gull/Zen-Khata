/// env.dart
///
/// Compile-time environment configuration for Zen Khata.
///
/// ── How it works ─────────────────────────────────────────────────────────────
/// Values are injected at build time via `--dart-define` flags.
/// They are NEVER stored in source code or committed to git.
///
/// ── Local development setup (one-time) ───────────────────────────────────────
/// 1. Copy `config/dart-defines.example.json` → `config/dart-defines.json`
/// 2. Fill in your real Supabase URL, anon key, etc.
/// 3. The `config/dart-defines.json` file is in .gitignore — it stays local.
///
/// ── Running the app ───────────────────────────────────────────────────────────
/// VS Code:  Uses `.vscode/launch.json` → dartDefinesFile points to the json.
/// CLI:      flutter run --dart-define-from-file=config/dart-defines.json
///
/// ── CI/CD ─────────────────────────────────────────────────────────────────────
/// Set each key as a CI secret/environment variable and pass via:
///   flutter build apk \
///     --dart-define=SUPABASE_URL=$SUPABASE_URL \
///     --dart-define=SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY

library;

class Env {
  Env._();

  // ── Supabase ──────────────────────────────────────────────────────────────
  /// Your Supabase project URL.
  /// e.g. https://abcdefghijkl.supabase.co
  static const supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '', // Empty → app shows config error on startup.
  );

  /// Supabase publishable (anon) key.
  /// Safe to use on the client — security is enforced by RLS policies.
  static const supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  // ── Firebase / FCM ────────────────────────────────────────────────────────
  /// Firebase Web API key (used by FCM on web builds only).
  /// Mobile reads google-services.json / GoogleService-Info.plist directly.
  static const firebaseWebApiKey = String.fromEnvironment(
    'FIREBASE_WEB_API_KEY',
    defaultValue: '',
  );

  // ── Feature flags (can be overridden per environment) ────────────────────
  /// Set to "true" in production builds to disable debug logging.
  static const isProduction = bool.fromEnvironment(
    'IS_PRODUCTION',
    defaultValue: false,
  );

  // ── Validation ────────────────────────────────────────────────────────────
  /// Returns true when all required environment variables are present.
  /// Call this on startup and show a clear error if false.
  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  /// Throws a [StateError] with a helpful message if env is not configured.
  /// Call from [main()] before initializing Supabase.
  static void assertConfigured() {
    if (!isConfigured) {
      throw StateError(
        '\n\n'
        '╔══════════════════════════════════════════════════════════════╗\n'
        '║          ZEN KHATA — MISSING ENVIRONMENT CONFIG             ║\n'
        '╠══════════════════════════════════════════════════════════════╣\n'
        '║  SUPABASE_URL and SUPABASE_ANON_KEY are not set.            ║\n'
        '║                                                              ║\n'
        '║  Quick fix:                                                  ║\n'
        '║  1. Copy config/dart-defines.example.json                   ║\n'
        '║        → config/dart-defines.json                           ║\n'
        '║  2. Fill in your Supabase project URL and anon key.         ║\n'
        '║  3. Run:                                                     ║\n'
        '║     flutter run --dart-define-from-file=config/dart-defines.json\n'
        '║  OR use VS Code with the provided launch.json config.       ║\n'
        '╚══════════════════════════════════════════════════════════════╝\n',
      );
    }
  }
}
