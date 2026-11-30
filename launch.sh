#!/bin/sh

flatpak-spawn --host --env=FLATPAK_ID="$FLATPAK_ID" bash -c "$(cat setup.sh)" || exit $?

CONTROLLER_BUDDY_PROFILES_DIR=/app/share/ControllerBuddy-Profiles exec ControllerBuddy "$@"
