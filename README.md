# Vibe Wall: setup in 10 minutes

## 1. Supabase (backend)
1. Go to supabase.com and create a new project.
2. Open **SQL Editor > New query**, paste everything from `schema.sql`, click **Run**.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.
4. In `index.html`, replace `PASTE_YOUR_PROJECT_URL` and `PASTE_YOUR_ANON_PUBLIC_KEY`.
5. For quick testing, open **Authentication > Providers > Email** and turn off "Confirm email".

## 2. Vercel (hosting)
1. Create a GitHub repo and upload this folder (`index.html`, `schema.sql`, `README.md`).
2. Sign up at vercel.com with GitHub.
3. Click **Add New > Project**, import the repo, leave all settings as they are, click **Deploy**.
   (No build step is needed. It is a static site that talks to Supabase.)

## 3. Last step
In Supabase, open **Authentication > URL Configuration** and set **Site URL** to your Vercel link.

The anon key is safe to publish. Row Level Security in `schema.sql` controls who can read, post and delete.
