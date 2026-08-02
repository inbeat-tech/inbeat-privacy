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

`gh` on this machine lives at `~/.local/bin/gh` (often not on PATH because that
line is commented in `~/.zshrc`). Use the full path, or:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Then:

```bash
gh auth login -h github.com -p ssh -w
cd ~/repos/inbeat-privacy
./publish.sh
```

**Without `gh`:** create an empty public repo named `inbeat-privacy` under
`SFantasy` on github.com, then:

```bash
cd ~/repos/inbeat-privacy
git remote add origin git@github.com:SFantasy/inbeat-privacy.git
git push -u origin main
```

Then GitHub → **Settings** → **Pages** → Deploy from branch → `main` / `(root)`.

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
