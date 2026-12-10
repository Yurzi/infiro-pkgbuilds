#!/bin/sh
# Pacman owns this install. The upstream updater would replace the packaged
# binary, and the native-installer health check expects ~/.local/bin/claude.
# That check warns on every start for this /opt + /usr/bin layout.
export DISABLE_UPDATES=1
export DISABLE_INSTALLATION_CHECKS=1
exec /opt/claude-code/bin/claude "$@"
