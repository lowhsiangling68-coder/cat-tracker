# Cat daily tracker: setup

You get a link that opens on any iPhone or Android phone with no sign-in. Entries are saved in your own free Supabase database, so every device sees the same log.

Files in this folder:

| File | What it is |
|---|---|
| `index.html` | The tracker page |
| `config.js` | Where you paste your Supabase address and key |
| `setup.sql` | Creates the table the tracker saves to |

## 1. Create the database (Supabase, about 5 minutes)

1. Go to https://supabase.com and sign up (free plan).
2. Click **New project**. Pick any name and region (choose the one nearest to you), set a database password, then click **Create**.
3. When the project is ready, open **SQL Editor** → **New query**. Paste everything from `setup.sql`, then click **Run**. You should see "Success".
4. Open **Project Settings** → **API** (or the **Connect** button) and find:
   - **Project URL**: looks like `https://abcdefgh.supabase.co`
   - **anon / publishable key**: a long string. **Do not** use the `service_role` / secret key.
5. Open `config.js` in a text editor and paste those two values between the quotes. Save the file.

## 2. Put the page online (GitHub Pages, about 5 minutes)

1. Go to https://github.com and sign up or sign in.
2. Click **+** → **New repository**. Give it a name such as `cat-tracker`, set it to **Public** (free Pages needs this), and click **Create repository**.
3. On the new repo page, click **uploading an existing file**. Drag in `index.html` and `config.js`, then click **Commit changes**.
4. Go to **Settings** → **Pages**. Under **Branch**, choose `main` and `/ (root)`, then click **Save**.
5. After a minute or two, the page shows your link: `https://<your-username>.github.io/cat-tracker/`

## 3. Put it on your phone

- **iPhone (Safari):** open the link, tap **Share** → **Add to Home Screen**.
- **Android (Chrome):** open the link, tap **⋮** → **Add to Home screen**.

The status line under the date should say **Synced**. If it says *Not connected yet*, check `config.js`.

## Good to know

- **The link is the lock.** Anyone who has it can read and add entries, so share it only with people who look after the cat. Search engines are asked not to list the page. Entries can't be deleted from the page.
- **The key in `config.js` is meant to be public.** The anon key only allows what `setup.sql` permits: reading days and adding or editing them.
- **Free Supabase projects pause after a week with no activity.** Logging daily keeps it awake. If it pauses, click **Restore** in Supabase, and no data is lost.
- **Backups:** in the tracker, **History** → **Download CSV**. You can also see every row in Supabase under **Table Editor → days**.
- **Updates sync every 30 seconds** and whenever you switch back to the app.
