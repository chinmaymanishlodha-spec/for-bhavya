# Setup Instructions

## 1. Create a Supabase Project

1. Go to [supabase.com](https://supabase.com) and sign in (or create a free account).
2. Click **New Project**.
3. Pick an organization, name the project (e.g. `bhavya-site`), set a database password, and choose a region close to you (e.g. `South Asia (Mumbai)`).
4. Wait for the project to finish provisioning (~2 minutes).

## 2. Run the SQL Setup Script

1. In the Supabase dashboard, go to **SQL Editor** (left sidebar).
2. Click **New query**.
3. Open the `setup.sql` file from this project and **paste the entire contents** into the editor.
4. Click **Run** (or press Ctrl+Enter / Cmd+Enter).
5. You should see "Success. No rows returned" for each statement. If you see errors about the storage bucket already existing, that's fine.

This script creates:
- Tables: `firsts`, `favourites`, `photo_slots`, `opened_letters`
- Row Level Security policies for public read/write
- Storage bucket `couple-photos` with public access policies
- Realtime enabled for all tables
- Seed data (10 firsts, 12 favourites) with deterministic IDs

## 3. Copy Your Supabase Credentials

1. In the Supabase dashboard, go to **Settings** > **API** (or **Project Settings** > **API**).
2. Copy the **Project URL** (looks like `https://abcdefghij.supabase.co`).
3. Copy the **anon / public** key (a long JWT string starting with `eyJ...`).
4. Open `index.html` in a text editor.
5. Find the CONFIG block at the top of the `<script>` section:

```js
const SUPABASE_URL  = 'YOUR_SUPABASE_URL';
const SUPABASE_KEY  = 'YOUR_SUPABASE_ANON_KEY';
const EDIT_CODE     = 'CHANGE_ME';
```

6. Replace `YOUR_SUPABASE_URL` with your Project URL.
7. Replace `YOUR_SUPABASE_ANON_KEY` with your anon key.
8. Replace `CHANGE_ME` with a 4-digit code you and Bhavya will use (e.g. `1234` or your anniversary date `0208`).

**Important:** Never use the `service_role` key here. The anon key is safe for frontend code.

## 4. Deploy on GitHub Pages

1. Create a new repository on GitHub (e.g. `for-bhavya`). Set it to **Private**.
2. Upload `index.html` to the repository (you can drag-and-drop on GitHub).
3. Go to the repository's **Settings** > **Pages**.
4. Under **Source**, select **Deploy from a branch**.
5. Select the `main` branch and `/ (root)` folder.
6. Click **Save**.
7. Wait 1-2 minutes, then visit `https://yourusername.github.io/for-bhavya/`.

## 5. Security Notes

- **Share the link only with Bhavya.** The site is public via the URL, but the edit code prevents strangers from changing anything. Keep the URL private between you two.
- The edit code is a casual lock, not enterprise security. It's stored in the HTML source. This is fine for a personal love letter site.
- The Supabase anon key is visible in the source code. This is by design: Row Level Security on the database ensures only the allowed operations (read, insert, update, delete) work. No one can access your Supabase dashboard or other projects with the anon key.
- Photos uploaded to the storage bucket are publicly accessible via their URL. This is necessary for them to display on the site.

---

# Two-Device Test Checklist

Open the site on your phone AND your laptop (or two different devices/browsers) at the same time.

## Basic Loading
- [ ] Opening screen (gate) appears with bear, flowers, "I made something for you"
- [ ] Tapping "what?" plays heart burst animation and reveals the main site
- [ ] Hero section shows with photo placeholder, names, days counter, wedding countdown
- [ ] All sections load: Our Firsts, Her Favourites, Go-To Orders, Soundtrack, Moments, Open When Letters, Finale

## Edit Lock
- [ ] Tapping "+ Remember another first?" prompts for the 4-digit couple code
- [ ] Wrong code shows error, correct code unlocks editing
- [ ] Once unlocked, tapping add buttons goes straight to the form (no re-prompt)

## Cross-Device Sync: Firsts
- [ ] **Device A:** Add a new first (e.g. "Test first", today's date)
- [ ] **Device B:** The new first appears in the timeline WITHOUT refreshing
- [ ] **Device A:** Delete the test first
- [ ] **Device B:** The first disappears WITHOUT refreshing

## Cross-Device Sync: Favourites
- [ ] **Device A:** Add a new favourite (e.g. category "Food", value "Test pizza")
- [ ] **Device B:** The new favourite appears in the grid WITHOUT refreshing
- [ ] **Device A:** Delete the test favourite
- [ ] **Device B:** The favourite disappears WITHOUT refreshing

## Cross-Device Sync: Photos
- [ ] **Device A:** Tap the hero photo slot, enter edit code, upload a photo
- [ ] Photo compresses and uploads, appears in the circular hero slot
- [ ] **Device B:** The photo appears in the hero slot WITHOUT refreshing
- [ ] **Device A:** Replace the photo with a different one
- [ ] **Device B:** The new photo appears WITHOUT refreshing
- [ ] **Device A:** Remove the photo
- [ ] **Device B:** The placeholder returns WITHOUT refreshing
- [ ] Repeat for at least one Moments polaroid slot

## Open When Letters
- [ ] "open when..." entry card appears with envelope count
- [ ] "Will you see it?" flow works: yes -> YAY -> envelopes
- [ ] "no" leads to "please say yes!" -> "fine" -> YAY
- [ ] All 5 envelopes open their letters with correct content
- [ ] "we argued" letter shows the argued photo slot
- [ ] Opened envelope badges appear after reading
- [ ] Final letter hug button spawns heart bursts with rotating messages
- [ ] "one last thing" finale letter displays with correct sign-off

## Go-To Orders
- [ ] All 6 go-to order items display with Swiggy and Zomato buttons
- [ ] Swiggy buttons open swiggy.com/search with correct query
- [ ] Zomato buttons open zomato.com/surat/search with correct query
- [ ] "without tomatoes" is emphasised on the McD order
- [ ] All buttons are at least 44px tap height on mobile

## Soundtrack
- [ ] Vinyl disk is visible and spinning
- [ ] Tapping the vinyl opens Apple Music link for "Is This Love"
- [ ] "Jigar Da Tukda" card is tappable and opens Apple Music link

## Finale
- [ ] Deep burgundy footer with gold "YOU ARE MY HOME" text
- [ ] Final photo slot is tappable (when edit unlocked)
- [ ] Wedding countdown displays correctly
- [ ] "From Chinmay, for Bhavya" sign-off shows

## Mobile (iPhone) Specific
- [ ] Site fits within viewport, no horizontal scrolling
- [ ] All tap targets are at least 44px
- [ ] Modals slide up from bottom with drag handle
- [ ] Safe area insets respected (no content under notch/home bar)
- [ ] Photo upload works from Camera Roll
- [ ] Date picker opens native iOS date picker

## Demo Mode (before Supabase setup)
- [ ] With placeholder config values, site shows "Demo mode" banner
- [ ] All seed content displays (firsts, favourites, orders, letters)
- [ ] Add/delete works locally (but won't sync)
