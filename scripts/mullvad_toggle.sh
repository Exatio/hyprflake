#!/usr/bin/env bash
# Toggle Mullvad. Waybar's custom/vpn listens for state changes itself.

case "$(mullvad status -j | jq -r .state)" in
    connected|connecting) mullvad disconnect ;;
    *)                    mullvad connect ;;
esac
