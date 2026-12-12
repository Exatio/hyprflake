#!/usr/bin/env bash
# Stream Mullvad tunnel state to waybar as JSON, one line per state change.
# `listen` prints the current state immediately, then every transition.

mullvad status -j listen | jq --unbuffered -c '{
    text: ((.state[:1] | ascii_upcase) + .state[1:]),
    class: .state,
    tooltip: (.details.location
        | if . and .hostname then "\(.hostname) — \(.city), \(.country)\n\(.ipv4 // "")"
          else "Mullvad VPN" end)
}'
