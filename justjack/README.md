# JustJack Symphony Setup

This folder contains the local Symphony workflow for the Linear project:

https://linear.app/justjack/project/justjack-4b2f52a60ce9/overview

## Start the Dashboard

```sh
export LINEAR_API_KEY="lin_api_..."
export SOURCE_REPO_URL="https://github.com/OWNER/REPO.git" # optional, but needed for coding tasks
/Users/jack/Library/Application Support/JustJackSymphony/justjack/run-symphony-dashboard.sh
```

Then open:

```text
http://127.0.0.1:4000/
```

## Notes

- `LINEAR_API_KEY` is required. Create it in Linear under Settings -> Security & access -> Personal API keys.
- `SOURCE_REPO_URL` is optional only for non-code/investigation tickets. For implementation tickets, set it so each issue workspace can clone the target repo.
- The workflow starts with `agent.max_concurrent_agents: 1` for a controlled first run.
- Workspaces are created under `../justjack-workspaces`.
- Logs are written under `../log`.

## LaunchAgent

The persistent launchd setup uses:

```text
~/Library/LaunchAgents/com.justjack.symphony.plist
~/Library/LaunchAgents/com.justjack.symphony.health.plist
```

The LaunchAgent calls `run-symphony-launchd.sh`, which reads the Linear token from Keychain service
`com.justjack.linear_api_key` for account `justjack`.

For implementation tickets, also store the repository URL so launchd can clone it into each issue workspace:

```sh
security add-generic-password -U -a justjack -s com.justjack.symphony.source_repo_url -w 'https://github.com/OWNER/REPO.git'
launchctl kickstart -k gui/$(id -u)/com.justjack.symphony
```

Health check:

```sh
/Users/jack/Library/Application Support/JustJackSymphony/justjack/check-symphony-health.sh
```
