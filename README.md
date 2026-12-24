# MyWorkspace | میز کار من

Private task data, public static website.

1. In GitHub Settings > Pages, choose Deploy from a branch, main, /(root), then Save.
2. Create a Supabase project and execute schema.sql in SQL Editor once. Disable public sign-ups and create a confirmed user in Authentication > Users. Do not share the password.
3. Set config.js to the Supabase project URL and publishable key (sb_publishable_...). Never commit a secret or service_role key.
4. Sign in at https://hfatemi7.github.io/MyWorkspace/ and import the private starter JSON or your previous dashboard backup using the بازیابی button. Never commit personal data to this public repository.
5. Check a task and confirm cloud save, then sign in on a second device and verify. Check row-level security with a second account. Use periodic backups.

The application refreshes when the window regains focus or when requested. Concurrent conflicting edits are rejected rather than silently overwritten. Unsaved edits are kept in memory until retry or backup. Live authentication, database storage and deployment must still be verified. No PWA or realtime push is implemented.
