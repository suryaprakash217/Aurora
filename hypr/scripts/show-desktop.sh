#!/usr/bin/env bash

set -euo pipefail

TMP_DIR="${XDG_RUNTIME_DIR:-/tmp}/hyprland-show-desktop"
mkdir -p "$TMP_DIR"

CURRENT_WORKSPACE="$(
    hyprctl monitors -j |
        jq -r '.[] | select(.focused == true) | .activeWorkspace.name'
)"

STATE_FILE="$TMP_DIR/$CURRENT_WORKSPACE"

if [[ -s "$STATE_FILE" ]]; then
    CMDS=""

    while IFS= read -r ADDRESS; do
        [[ -z "$ADDRESS" ]] && continue

        CMDS+="dispatch movetoworkspacesilent name:${CURRENT_WORKSPACE},address:${ADDRESS};"
    done < "$STATE_FILE"

    if [[ -n "$CMDS" ]]; then
        hyprctl --batch "$CMDS"
    fi

    rm -f "$STATE_FILE"
    exit 0
fi

mapfile -t WINDOWS < <(
    hyprctl clients -j |
        jq -r --arg WS "$CURRENT_WORKSPACE" '
            .[]
            | select(.workspace.name == $WS)
            | .address
        '
)

if [[ ${#WINDOWS[@]} -eq 0 ]]; then
    exit 0
fi

CMDS=""

for ADDRESS in "${WINDOWS[@]}"; do
    [[ -z "$ADDRESS" ]] && continue
    CMDS+="dispatch movetoworkspacesilent special:desktop,address:${ADDRESS};"
done

if [[ -n "$CMDS" ]]; then
    hyprctl --batch "$CMDS"
fi

printf '%s\n' "${WINDOWS[@]}" > "$STATE_FILE"
