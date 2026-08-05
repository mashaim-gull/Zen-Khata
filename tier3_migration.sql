-- tier3_migration.sql

-- 1. App Settings Table
CREATE TABLE app_settings (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL,
    description TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Announcements Table
CREATE TABLE announcements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    target_audience TEXT DEFAULT 'all',
    sent_by UUID, -- Usually references auth.users(id) but can be left generic for now
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. RLS for App Settings
ALTER TABLE app_settings ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read app settings"
ON app_settings FOR SELECT
USING (true);

CREATE POLICY "Only admins can modify app settings"
ON app_settings FOR ALL
USING (
    EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = auth.uid() AND role = 'admin'
    )
);

-- 4. RLS for Announcements
ALTER TABLE announcements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read announcements"
ON announcements FOR SELECT
USING (true);

CREATE POLICY "Only admins can modify announcements"
ON announcements FOR ALL
USING (
    EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = auth.uid() AND role = 'admin'
    )
);

-- Initial App Settings
INSERT INTO app_settings (key, value, description) VALUES
('maintenance_mode', 'false', 'Enable to put the app in maintenance mode'),
('global_banner', '', 'A banner message shown at the top of the dashboard'),
('min_app_version', '1.0.0', 'Minimum required app version'),
('support_email', 'support@zenvyro.com', 'Contact email for support')
ON CONFLICT (key) DO NOTHING;
