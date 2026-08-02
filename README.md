# InBeat legal pages (GitHub Pages)

Static privacy policy and terms for App Store / Google Play listings.

## Public URLs (after Pages is enabled)

| Page | URL |
|------|-----|
| Privacy (ZH) | https://sfantasy.github.io/inbeat-privacy/ |
| Terms (ZH) | https://sfantasy.github.io/inbeat-privacy/terms.html |
| Privacy (EN) | https://sfantasy.github.io/inbeat-privacy/en/ |
| Terms (EN) | https://sfantasy.github.io/inbeat-privacy/en/terms.html |

## Enable GitHub Pages

1. Push this repo to `SFantasy/inbeat-privacy`.
2. GitHub → **Settings** → **Pages**.
3. Source: **Deploy from a branch** → `main` → `/ (root)` → Save.

## App Store Connect

Paste the Chinese privacy URL into **App Privacy** / **Privacy Policy URL**:

```text
https://sfantasy.github.io/inbeat-privacy/
```

Contact email used in the pages: `forever.fantasy27@gmail.com` (update in the HTML if you prefer a dedicated address).

## Local preview

```bash
python3 -m http.server 8080
# open http://localhost:8080/
```
