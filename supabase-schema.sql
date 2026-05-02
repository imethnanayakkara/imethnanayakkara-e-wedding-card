-- Wedding Card Database Schema
-- Run this in your Supabase SQL Editor

-- RSVP responses table
CREATE TABLE IF NOT EXISTS rsvp_responses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT,
  guests INTEGER DEFAULT 1,
  message TEXT,
  attending BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Wedding settings table
CREATE TABLE IF NOT EXISTS wedding_settings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  groom_name TEXT DEFAULT 'Groom Name',
  bride_name TEXT DEFAULT 'Bride Name',
  wedding_date TIMESTAMPTZ DEFAULT '2025-01-01T10:00:00Z',
  venue_name TEXT DEFAULT 'Grand Hotel Colombo',
  venue_address TEXT DEFAULT 'No.2 Sir Chittampalam A. Gardiner Mawatha, Colombo 02',
  venue_lat DOUBLE PRECISION DEFAULT 6.9271,
  venue_lng DOUBLE PRECISION DEFAULT 79.8612,
  venue_maps_url TEXT DEFAULT 'https://maps.google.com',
  hero_tagline TEXT DEFAULT 'Two souls, one journey',
  invitation_text TEXT DEFAULT 'Together with their families, joyfully invite you to celebrate their wedding',
  email_from TEXT DEFAULT 'wedding@example.com',
  couple_photo_url TEXT DEFAULT '',
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Wedding photos/album table
CREATE TABLE IF NOT EXISTS wedding_photos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  url TEXT NOT NULL,
  caption TEXT,
  sort_order INTEGER DEFAULT 0,
  is_hero BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insert default settings
INSERT INTO wedding_settings (id) VALUES ('00000000-0000-0000-0000-000000000001')
ON CONFLICT (id) DO NOTHING;

-- Enable Row Level Security
ALTER TABLE rsvp_responses ENABLE ROW LEVEL SECURITY;
ALTER TABLE wedding_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE wedding_photos ENABLE ROW LEVEL SECURITY;

-- Public can insert RSVP
CREATE POLICY "Anyone can submit RSVP" ON rsvp_responses FOR INSERT WITH CHECK (true);

-- Public can read settings
CREATE POLICY "Anyone can read settings" ON wedding_settings FOR SELECT USING (true);

-- Public can read photos
CREATE POLICY "Anyone can read photos" ON wedding_photos FOR SELECT USING (true);

-- Service role can do everything (for admin panel)
CREATE POLICY "Service role full access rsvp" ON rsvp_responses USING (true) WITH CHECK (true);
CREATE POLICY "Service role full access settings" ON wedding_settings USING (true) WITH CHECK (true);
CREATE POLICY "Service role full access photos" ON wedding_photos USING (true) WITH CHECK (true);

-- Storage bucket for wedding photos
-- Run these in Supabase Dashboard > Storage:
-- 1. Create bucket named "wedding-photos" (public)
-- 2. Create bucket named "couple-photos" (public)
