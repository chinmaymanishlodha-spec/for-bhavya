-- ============================================================
--  Chinmay & Bhavya — Supabase setup script
--  Paste this entire file into the Supabase SQL Editor and run.
-- ============================================================

-- 1. Tables
-- ---------

CREATE TABLE IF NOT EXISTS firsts (
  id          TEXT PRIMARY KEY,
  date_iso    TEXT NOT NULL,
  date_label  TEXT NOT NULL,
  title       TEXT NOT NULL,
  note        TEXT DEFAULT '',
  emoji       TEXT DEFAULT '❤️',
  is_seed     BOOLEAN DEFAULT FALSE,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS favourites (
  id           TEXT PRIMARY KEY,
  category     TEXT NOT NULL,
  value        TEXT DEFAULT '',
  note         TEXT DEFAULT '',
  emoji        TEXT DEFAULT '✨',
  is_seed      BOOLEAN DEFAULT FALSE,
  sort_order   INTEGER DEFAULT 0,
  display_data JSONB DEFAULT '{}',
  created_at   TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS photo_slots (
  slot_id      TEXT PRIMARY KEY,
  photo_url    TEXT NOT NULL,
  storage_path TEXT NOT NULL,
  created_at   TIMESTAMPTZ DEFAULT NOW(),
  updated_at   TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS opened_letters (
  letter_id  TEXT PRIMARY KEY,
  opened_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Row Level Security
-- ---------------------

ALTER TABLE firsts         ENABLE ROW LEVEL SECURITY;
ALTER TABLE favourites     ENABLE ROW LEVEL SECURITY;
ALTER TABLE photo_slots    ENABLE ROW LEVEL SECURITY;
ALTER TABLE opened_letters ENABLE ROW LEVEL SECURITY;

-- firsts policies
CREATE POLICY "Public read firsts"   ON firsts FOR SELECT USING (true);
CREATE POLICY "Public insert firsts" ON firsts FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update firsts" ON firsts FOR UPDATE USING (true);
CREATE POLICY "Public delete firsts" ON firsts FOR DELETE USING (true);

-- favourites policies
CREATE POLICY "Public read favourites"   ON favourites FOR SELECT USING (true);
CREATE POLICY "Public insert favourites" ON favourites FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update favourites" ON favourites FOR UPDATE USING (true);
CREATE POLICY "Public delete favourites" ON favourites FOR DELETE USING (true);

-- photo_slots policies
CREATE POLICY "Public read photo_slots"   ON photo_slots FOR SELECT USING (true);
CREATE POLICY "Public insert photo_slots" ON photo_slots FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update photo_slots" ON photo_slots FOR UPDATE USING (true);
CREATE POLICY "Public delete photo_slots" ON photo_slots FOR DELETE USING (true);

-- opened_letters policies
CREATE POLICY "Public read opened_letters"   ON opened_letters FOR SELECT USING (true);
CREATE POLICY "Public insert opened_letters" ON opened_letters FOR INSERT WITH CHECK (true);

-- 3. Storage bucket for couple photos
-- ------------------------------------

INSERT INTO storage.buckets (id, name, public)
VALUES ('couple-photos', 'couple-photos', true)
ON CONFLICT (id) DO NOTHING;

CREATE POLICY "Public read couple-photos"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'couple-photos');

CREATE POLICY "Public upload couple-photos"
  ON storage.objects FOR INSERT
  WITH CHECK (bucket_id = 'couple-photos');

CREATE POLICY "Public update couple-photos"
  ON storage.objects FOR UPDATE
  USING (bucket_id = 'couple-photos');

CREATE POLICY "Public delete couple-photos"
  ON storage.objects FOR DELETE
  USING (bucket_id = 'couple-photos');

-- 4. Enable Realtime for all three data tables
-- ---------------------------------------------

ALTER PUBLICATION supabase_realtime ADD TABLE firsts;
ALTER PUBLICATION supabase_realtime ADD TABLE favourites;
ALTER PUBLICATION supabase_realtime ADD TABLE photo_slots;
ALTER PUBLICATION supabase_realtime ADD TABLE opened_letters;

-- 5. Seed data — deterministic IDs, ON CONFLICT DO NOTHING
-- ---------------------------------------------------------

-- Our Firsts seeds
INSERT INTO firsts (id, date_iso, date_label, title, note, emoji, is_seed) VALUES
  ('seed-first-met',       '2026-08-02', '2nd Aug 2026',              'First time we met',           '',                                '🤝', true),
  ('seed-held-hands',      '2026-08-05', '5th Aug 2026',              'First time we held hands',    '',                                '🫶', true),
  ('seed-first-kiss',      '2026-08-06', '6th Aug 2026',              'First time we kissed',        '',                                '💋', true),
  ('seed-insta-launch',    '2026-08-11', '11th Aug 2026',             'First Instagram hard launch',  '',                               '📱', true),
  ('seed-surprise',        '2026-08-22', '22nd Aug 2026',             'First surprise delivery',     'chocolate truffle cake & red roses','🎂🌹', true),
  ('seed-engagement',      '2026-08-30', '30th Aug 2026',             'Ring exchange & engagement',  'Grand Murli, Surat',              '💍', true),
  ('seed-one-month',       '2026-09-05', '5th Sep 2026',              'One-month anniversary',       '',                                '🗓️', true),
  ('seed-bikaner-trip',    '2026-10-11', '11th to 15th Oct 2026',     'First trip to Bikaner',       '11th to 15th October 2026',       '🚆', true),
  ('seed-karwa-chauth',    '2026-10-29', '29th Oct 2026',             'First Karwa Chauth',          '',                                '🪔', true),
  ('seed-first-fight',     '2026-11-07', '7th Nov 2026',              'First fight',                 'and we still chose us',           '⚡', true)
ON CONFLICT (id) DO NOTHING;

-- Her Favourites seeds
INSERT INTO favourites (id, category, value, note, emoji, is_seed, sort_order, display_data) VALUES
  ('seed-fav-colour',   'Colour',    'light pink & light purple', '',                                                   '🩷', true, 1,
   '{"swatches":["#f7c8d3","#d9c8f2"]}'::jsonb),
  ('seed-fav-flowers',  'Flowers',   'white lilies & red roses',  '',                                                   '🌹', true, 2, '{}'::jsonb),
  ('seed-fav-food',     'Food',      '',                          '',                                                   '🍕', true, 3,
   '{"rows":[{"item":"crispy buttery benne dosas","query":"benne dosa"},{"item":"sourdough pizza (paneer & peri-peri)","query":"sourdough pizza paneer peri peri"},{"item":"McAloo Tikki burgers","query":"McAloo Tikki burger McDonalds"}]}'::jsonb),
  ('seed-fav-drinks',   'Drinks',    '',                          '',                                                   '🥤', true, 4,
   '{"rows":[{"item":"Vietnamese coffee","note":"from Kofio & Livestream","query":"Vietnamese coffee"},{"item":"iced coffee & milkshakes","query":"iced coffee milkshake"}]}'::jsonb),
  ('seed-fav-sweets',   'Sweets',    '',                          '',                                                   '🍰', true, 5,
   '{"rows":[{"item":"jumbo rasgullas","note":"from Desai Gaurishankar","query":"Desai Gaurishankar rasgulla"},{"item":"chocolate truffle cake","query":"chocolate truffle cake"},{"item":"cakes","note":"from Deliciae by Bunty Mahajan","query":"Deliciae by Bunty Mahajan cake"}]}'::jsonb),
  ('seed-fav-movies',   'Movies & Shows', '',                     '',                                                   '🎬', true, 6,
   '{"chips":["2 States","Kabhi Khushi Kabhie Gham","Heyy Babyy","Yeh Jawaani Hai Deewani","Jab We Met","Kismat Konnection","Friends","The Office"],"wide":true}'::jsonb),
  ('seed-fav-song',     'Song',      'Is This Love',              'Mohit Chauhan & Shreya Ghoshal',                     '🎶', true, 7,
   '{"link":"https://music.apple.com/in/song/is-this-love/1537027354"}'::jsonb),
  ('seed-fav-jigar',    'vibed with my babezuu on', 'Jigar Da Tukda', 'from Ladies vs Ricky Bahl · Salim Merchant & Shraddha Pandit', '🎵', true, 8,
   '{"link":"https://music.apple.com/in/song/jigar-da-tukda/935622064","handLabel":true}'::jsonb),
  ('seed-fav-footwear', 'Footwear',  '',                          'US 4 · UK 4',                                        '👟', true, 9,
   '{"lines":["heels & slip-ons","sneakers"]}'::jsonb),
  ('seed-fav-style',    'Style',     'looks good in everything',  '',                                                   '💜', true, 10, '{}'::jsonb),
  ('seed-fav-travel',   'Travel',    '',                          '',                                                   '🚂', true, 11,
   '{"lines":["beach person","comfortable train journeys together"],"wide":true}'::jsonb),
  ('seed-fav-hobbies',  'Hobbies',   'very creative, likes to sketch & draw', '',                                       '🎨', true, 12,
   '{"wide":true}'::jsonb)
ON CONFLICT (id) DO NOTHING;

-- Done! Your tables, policies, storage bucket and seed data are ready.
