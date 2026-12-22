# Pushing This Textbook Repository to GitHub

This folder (`06_SVH_GitHub_Textbook`) is initialized as an independent local Git repository on branch `main`, completely separate from the local HTML business suite website (`SVH_Business_Suite.html`). No credentials, API keys, or personal access tokens are stored inside this folder.

---

## Option A — Push Using a GitHub Personal Access Token (PAT / Fine-Grained Token)

1. Sign in to GitHub and create a new empty repository (for example, `svh-textbook-direct-proportionality`). Leave **Add a README**, **.gitignore**, and **License** unchecked so the remote starts empty.
2. Generate a **Fine-Grained Personal Access Token** (or Classic PAT with `repo` scope) under **GitHub Settings → Developer settings → Personal access tokens**.
3. Open Terminal and run:

```zsh
cd "/Users/pyles/Downloads/SVH Business Folder/06_SVH_GitHub_Textbook"
git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/<YOUR_REPO_NAME>.git
git push -u origin main
```

When macOS Git prompts for a password, paste your Personal Access Token (macOS Keychain will store it securely so you do not need to paste it into any file).

---

## Option B — Push Using the GitHub CLI (`gh`)

If you prefer creating and pushing the repository in one flow with the GitHub CLI:

```zsh
cd "/Users/pyles/Downloads/SVH Business Folder/06_SVH_GitHub_Textbook"
gh auth login
gh repo create svh-textbook-direct-proportionality --private --source=. --remote=origin --push
```

Change `--private` to `--public` whenever you are ready to publish the chapter publicly on GitHub.

---

## Rebuilding Figures & Running Pre-Push Checks

Before any future commit or push, you can regenerate all five vector SVG figures from exact math and run the SVH notation and link auditor:

```zsh
/usr/bin/ruby scripts/generate_figures.rb
/usr/bin/ruby scripts/audit_repo.rb
```
