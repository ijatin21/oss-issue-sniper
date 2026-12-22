# OSS Issue Sniper

Find fresh, unclaimed GitHub issues that are actually likely to get merged—and check how healthy the repo is before you start coding.

## What it does

- **Finds unclaimed issues** — searches GitHub for open, unassigned issues with `0 comments`.
- **Filters by who opened the issue** — focus on issues raised by **Maintainers** or **Long-Time Contributors** (they have clear scope and much higher merge odds).
- **Filter by Organization** — pick a popular open-source org from the dropdown or type any GitHub org name.
- **Checks Bus Factor & PR Merge Rate** — click **Bus Factor** on any issue to see how many maintainers run the repo, what % of recent PRs get merged, and how fast they merge.
- **Built-in Hourly Rate Limit** — limits each browser to **25 live GitHub checks per hour** (shown as `left/hr`) so you don't accidentally hit GitHub's anonymous API throttle. Already-searched results and already-audited repos load from cache and don't use any quota. *(Optional: add a free read-only GitHub token to raise the limit to 500/hour.)*

## Quick terms (plain English)

- **Match %** — an estimate of how likely the issue is to get merged (higher when a maintainer opened it, nobody has commented yet, and it's recent).
- **Bus Factor** — the smallest number of developers responsible for 50% of the repo's recent commits. `1` = one person runs everything; `3+` = healthier team.

## How to use it

1. Choose an **Organization** (or *Any Organization*) and a **Language**.
2. Keep **Maintainers & Contributors** selected and click **Snipe**.
3. Click **Bus Factor** on any issue you like, then click the title to open it on GitHub.

## Run locally

No setup or install needed—just double-click `index.html` to open it in your browser.

## Push to GitHub & Deploy Live

### Option 1: One-command deploy (creates repo + live site)
```bash
./deploy.sh
```

### Option 2: Push to your own existing GitHub repo
```bash
git add .
git commit -m "Initial commit: OSS Issue Sniper"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```
Then on GitHub, open your repo → **Settings** → **Pages** → set **Source** to **GitHub Actions**. Your live site will publish automatically at `https://YOUR_USERNAME.github.io/YOUR_REPO/`.

## License

MIT
