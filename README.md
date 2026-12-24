# OSS Issue Sniper

Find fresh, unclaimed GitHub and Jira issues that have no open pull requests—and check how healthy the repo is before you start coding.

## What it does

- **Hides issues with open PRs** — uses GitHub's `-linked:pr` filter by default, and cross-checks Jira tickets against open GitHub pull requests so you don't waste time on work already in progress.
- **Tracks both GitHub & Jira** — switch to the **Jira** tab and type any org, repo, or project name (like `musicbrainz/picard`, `listenbrainz`, `kafka`, `fineract`, or `jenkins`) to auto-resolve its Jira board and JQL filter. GitHub issue cards also auto-link any mentioned Jira ticket keys.
- **Filters by who opened the issue** — focus on issues raised by **Maintainers & Long-Time Contributors** across both GitHub and Jira.
- **Org or Repo search with smart widening** — pick an org or type any `owner/repo`. If strict labels return too few matches for a specific org, it automatically widens the search so you still see open unclaimed work.
- **Checks Bus Factor & PR Merge Rate** — click **Bus Factor** on any issue to see how many maintainers run the repo, what % of recent PRs get merged, and how fast they merge.
- **Built-in Hourly Rate Limit** — limits each browser to **25 live GitHub checks per hour** (shown as `left/hr`) with instant caching for repeat searches.

## Quick terms

- **Match %** — estimates how likely an issue is to get merged (higher when a maintainer opened it, nobody has commented yet, and it's recent).
- **Bus Factor** — the smallest number of developers responsible for 50% of the repo's recent commits (`1` = one person runs everything; `3+` = healthier team).

## How to use it

1. Pick **GitHub** or **Jira** in the top-right toggle.
2. On **GitHub**, choose an **Org or Repo**, **Language**, and keep **No open PR** + **Maintainers & Long-Time Contributors** selected, then click **Snipe**.
3. On **Jira**, type any repo or org (e.g. `musicbrainz/picard`) or tap a quick chip to open the pre-filtered Jira board, paste/upload Jira JSON for open-PR filtering, or connect an optional proxy URL.
4. Click **Bus Factor** on any card to check repo health before jumping in.

## Run locally

Clone the repo and open `index.html` in any browser—no install or build step needed.

## License

MIT
