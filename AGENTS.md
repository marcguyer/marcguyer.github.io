# AGENTS.md

Instructions for coding agents working in this repository. CLAUDE.md imports this file, so keep everything here.

Personal site and blog for Marc Guyer (https://marc.guyer.me), built with Hugo.

- Work on `dev`. Pushing to `dev` builds and deploys the site (`.github/workflows/deploy.yml`), which
  publishes the generated `public/` to `master`. Never commit to `master` or edit `public/` by hand.
- Customize the themes by overriding files in the root `layouts/`, never by editing `themes/`.
  `hugo-cloak-email` loads before `beautifulhugo`, so its email cloaking takes precedence.
- Custom shortcodes (`layouts/shortcodes/`): `cloakemail` (JavaScript email protection),
  `githubfile` (embeds a GitHub file with syntax highlighting), `collapse` (collapsible section).
