# OSS Issue Sniper

Find fresh, unclaimed GitHub issues that are actually likely to get merged—and check how healthy the repo is before you start coding.

## What it does

- **Finds unclaimed issues** — searches GitHub for open, unassigned issues with `0 comments`.
- **Filters by who opened the issue** — focus on issues raised by **Maintainers** or **Long-Time Contributors** (clearer scope and much higher merge odds).
- **Filter by Organization** — pick a popular open-source org from the dropdown or type any GitHub org name.
- **Checks Bus Factor & PR Merge Rate** — click **Bus Factor** on any issue to see how many maintainers run the repo, what % of recent PRs get merged, and how fast they merge.
- **Built-in Hourly Rate Limit** — limits each browser to **25 live GitHub checks per hour** (shown as `left/hr`) so you don't hit GitHub's anonymous API throttle. Already-searched results and audited repos load from cache without using quota.

## Quick terms

- **Match %** — estimates how likely an issue is to get merged (higher when a maintainer opened it, nobody has commented yet, and it's recent).
- **Bus Factor** — the smallest number of developers responsible for 50% of the repo's recent commits (`1` = one person runs everything; `3+` = healthier team).

## How to use it

1. Choose an **Organization** (or *Any Organization*) and a **Language**.
2. Keep **Maintainers & Contributors** selected and click **Snipe**.
3. Click **Bus Factor** on any issue you like, then click the title to open it on GitHub.

## Run locally

Clone the repo and open `index.html` in any browser—no install or build step needed.

## License

MIT
