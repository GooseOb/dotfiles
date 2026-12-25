#!/usr/bin/env bash
# Toggle OBS recording via its built-in obs-websocket server.
# Bound to SUPER + R in hyprland.conf.

set -u

obs_cfg="$HOME/.config/obs-studio/plugin_config/obs-websocket/config.json"

if ! pgrep -x obs > /dev/null; then
	notify-send -a OBS "OBS is not running"
	exit 1
fi

if [[ $(jq -r '.server_enabled // false' "$obs_cfg") != "true" ]]; then
	notify-send -a OBS "OBS WebSocket server is disabled (Tools → WebSocket Server Settings)"
	exit 1
fi

port=$(jq -r '.server_port // 4455' "$obs_cfg")
password=$(jq -r '.server_password // ""' "$obs_cfg")
url="obsws://127.0.0.1:${port}/${password}"

if ! out=$(obs-cmd --websocket "$url" recording toggle 2>&1); then
	notify-send -a OBS "Recording toggle failed: ${out}"
	exit 1
fi

notify-send -a OBS "$out"
