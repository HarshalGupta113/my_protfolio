# Deploying the Flutter Web App to GitHub Pages

This guide explains how to build and deploy the `my_protfolio` Flutter web application to GitHub Pages (`gh-pages` branch).

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and available on your `PATH`
- `git` configured with push access to `https://github.com/HarshalGupta113/my_protfolio.git`
- Repository **Settings → Pages** configured to deploy from the `gh-pages` branch (`/` root)

---

## 1. Commit and Push Your Source Changes

Before building, ensure all source changes are committed and pushed to your working branch (for example, `feat/one-piece-grand-line-theme` or `main`):

```bash
git status
git add -A
git commit -m "feat: your commit message"
git push origin <your-branch-name>
```

---

## 2. Build the Flutter Web App

Build the release web bundle with `--base-href /` for root-domain hosting (such as Vercel at `https://my-protfolio-vert-beta.vercel.app/` or a custom domain):

```bash
flutter clean
flutter pub get
flutter build web --release --base-href /
```

> **Note:** If you are serving directly from GitHub's project URL (`https://harshalgupta113.github.io/my_protfolio/`) without Vercel or a custom domain, use `--base-href /my_protfolio/` instead.

The compiled static site will be generated in `build/web/`.

---

## 3. Deploy `build/web/` to the `gh-pages` Branch

Use a temporary `git worktree` so your current working branch stays untouched:

```bash
# Fetch the latest remote branches
git fetch origin

# Create a temporary worktree for gh-pages
git worktree add -B gh-pages /tmp/gh-pages-deploy origin/gh-pages

# Clear old build files (preserving .git) and copy the new build
find /tmp/gh-pages-deploy -mindepth 1 -maxdepth 1 ! -name '.git' -exec rm -rf {} +
cp -R build/web/. /tmp/gh-pages-deploy/

# Add .nojekyll so GitHub Pages serves files/folders starting with underscores if any
touch /tmp/gh-pages-deploy/.nojekyll

# Commit and push to gh-pages
cd /tmp/gh-pages-deploy
git add -A
git commit -m "chore: deploy web build to gh-pages"
git push origin gh-pages

# Return to the project root and clean up the worktree
cd -
git worktree remove /tmp/gh-pages-deploy
```

---

## 4. Verify the Deployment

1. Open **GitHub → Repository → Actions** (or **Settings → Pages**) to confirm the `pages build and deployment` workflow succeeded.
2. Visit the live site at:
   **https://harshalgupta113.github.io/my_protfolio/**
3. If you see a cached version, do a hard refresh (`Cmd + Shift + R` on macOS, `Ctrl + Shift + R` on Windows/Linux).
