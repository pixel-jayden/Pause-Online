# Pause cloud accounts

Pause uses one centrally configured Supabase project for all users. Visitors do **not** need to create or connect their own Supabase projects.

## Shared project configuration

The website is configured with the project's URL and its Supabase publishable key. A publishable key is designed to be included in public browser applications; it is not an administrative secret.

**Never put a Supabase secret key or service-role key in this repository or browser code.**

## One-time Supabase setup

1. Open the Supabase project dashboard for the project configured in `index.html`.
2. In **SQL Editor**, run the contents of `supabase-setup.sql`. This creates the `pause_data` table and its Row Level Security (RLS) policies.
3. In **Authentication → URL Configuration**, set the Site URL to the published Pause website and add that URL to the allowed Redirect URLs.
4. In **Authentication → Providers**, ensure Email sign-in is enabled. Configure email confirmation according to your preference.

## How user data is protected

- Users sign in with their own email and password through Supabase Auth.
- Each user's saved Pause data is stored against their authenticated user ID.
- RLS policies restrict reading, inserting, and updating rows to the authenticated owner (`auth.uid() = user_id`).
- The website uses only the publishable key. Do not grant browser clients access with a service-role or secret key.

Review the policies in `supabase-setup.sql` before launching publicly. Test with two separate accounts and verify that neither account can read or change the other's row.

## Existing browser data

If an older version of Pause has data saved in this browser, the app may migrate that local data to the first account that signs in on this browser. If multiple people have used the old app on the same browser, separate or export that data before signing in.
