# CarSale
Responsive South African vehicle dealership site. Static HTML/CSS/ES modules with Supabase inventory, enquiries and staff authentication. No build step.

## Run
From this folder run `python -m http.server 8000` and visit http://localhost:8000. Internet access is needed for Supabase and the pinned client module, fonts and illustrative photos.

## Deploy
Upload the folder contents (not the enclosing folder) to the root of cmnetworksza/carsale. Use a static hosting provider or GitHub Pages from main/root. The project already uses the existing Supabase URL and publishable key, which is intended for public clients. Never add a secret or service-role key.

## Staff setup
In Supabase Authentication > Users create the intended staff user with a strong password. In the SQL editor, grant only that specific trusted user the staff role using their actual UUID:
```sql
update auth.users set raw_app_meta_data = coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"dealer_admin"}'::jsonb where id = 'REPLACE_WITH_STAFF_UUID'::uuid;
```
Sign in at admin.html. Add cars with status draft, then switch to available to publish. Use HTTPS image URLs from your own authorised photos. Sold and draft cars are hidden from public listings. No fake stock has been added.

## Database
The schema in database/schema.sql was already applied to the existing carsale project. Do not rerun there. Public users may read available cars and submit enquiries, but cannot read enquiries. Only staff with trusted app_metadata role can manage stock or read enquiries. Before launch, add CAPTCHA/rate limiting for public enquiries (e.g. a protected server/Edge Function and revoke direct anonymous insert), confirm privacy/POPIA notice, configure Auth settings (disable unnecessary self-signup, configure allowed site URLs and secure staff accounts), replace generic brand and illustrative imagery with approved dealership assets, and test live forms and login. Finance calculator is illustrative, not a lender application.
