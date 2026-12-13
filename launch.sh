#!/bin/sh

setup_script=$(cat /app/bin/setup.sh) || exit $?
flatpak-spawn --host --env=FLATPAK_ID="$FLATPAK_ID" bash -c "$setup_script" || exit $?

CONTROLLER_BUDDY_PROFILES_DIR=/app/share/ControllerBuddy-Profiles exec ControllerBuddy "$@"
