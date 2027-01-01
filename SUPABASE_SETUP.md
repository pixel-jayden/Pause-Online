# Setting up Pause cloud accounts

Pause uses Supabase for email/password authentication and private cloud storage.

## 1. Create a Supabase project
1. Create a project at https://supabase.com/dashboard.
2. Open Project Settings → API (or Data API).
3. Copy the Project URL and the publishable/anon public key. Never use a service-role key in this website.

## 2. Create the private data table
1. In the Supabase dashboard, open SQL Editor.
2. Open `supabase-setup.sql` in this repository and copy its contents into a new SQL query.
3. Run the query. It creates `pause_data` and Row Level Security policies so each signed-in user can only read and change their own row.

Before testing email confirmation, open Authentication → URL Configuration in Supabase and add the URL where you host Pause to the allowed Site URL / Redirect URLs. This lets confirmation links return to your app.

## 3. Connect Pause
1. Open the Pause website.
2. Paste the Project URL and publishable/anon public key into the connection screen.
3. Create an account with your email and a password, then confirm the email if Supabase asks you to.
4. Sign in. Goals and milestones are saved to that account in the cloud.

The project URL and public anon key are stored in this browser so the app can reconnect. They are not passwords. Do not put a Supabase service-role key in the website.

## Data isolation
Every row is keyed to the authenticated Supabase user ID. The SQL policies enforce that users can only access their own row, even if they try to call the database directly.

## Existing browser data
If the original Pause app has data saved in this browser, it is copied to the first account that signs in on this browser, then the old shared local copy is removed. If multiple people have already used the old app on the same browser, export or separate that data before the first account signs in.
