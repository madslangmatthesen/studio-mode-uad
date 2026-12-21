#!/bin/bash

UID_NUM=$(id -u)
DOMAIN="gui/$UID_NUM"
SSL_LABEL="com.sslcontrolroom.daemon"
SSL_PLIST="/Library/LaunchAgents/com.sslcontrolroom.daemon.plist"
UA_APP="/Library/Application Support/Universal Audio/Apollo/UA Mixer Engine.app"

echo "=== STUDIO MODE ==="

# Start SSL 360 Core
if launchctl print "$DOMAIN/$SSL_LABEL" >/dev/null 2>&1; then
    echo "SSL 360 Core already running."
else
    launchctl bootstrap "$DOMAIN" "$SSL_PLIST" || {
        echo "ERROR: Could not start SSL 360 Core."
        exit 1
    }
    echo "SSL 360 Core started."
fi

# Start UA Connect
if pgrep -x "UA Connect" >/dev/null; then
    echo "UA Connect already running."
else
    open -a "UA Connect"
    sleep 3

    if pgrep -x "UA Connect" >/dev/null; then
        echo "UA Connect started."
    else
        echo "ERROR: UA Connect did not start."
        exit 1
    fi
fi

# Start UA Mixer Engine
if pgrep -x "UA Mixer Engine" >/dev/null; then
    echo "UA Mixer Engine already running."
else
    open -a "$UA_APP" --args -silent
    sleep 3

    if pgrep -x "UA Mixer Engine" >/dev/null; then
        echo "UA Mixer Engine started."
    else
        echo "ERROR: UA Mixer Engine did not start."
        exit 1
    fi
fi

echo "Studio mode complete."
