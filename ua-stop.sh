#!/bin/bash

UID_NUM=$(id -u)
DOMAIN="gui/$UID_NUM"
SSL_LABEL="com.sslcontrolroom.daemon"
SSL_PLIST="/Library/LaunchAgents/com.sslcontrolroom.daemon.plist"

echo "=== OUT OF STUDIO MODE ==="

# SSL 360 core
if launchctl print "$DOMAIN/$SSL_LABEL" >/dev/null 2>&1; then
    launchctl bootout "$DOMAIN" "$SSL_PLIST"
    echo "SSL 360 Core stopped."
else
    echo "SSL 360 Core already stopped."
fi

# UA Connect
if pgrep -x "UA Connect" >/dev/null; then
    osascript -e 'tell application "UA Connect" to quit'
    sleep 3
    echo "UA Connect stopped."
else
    echo "UA Connect already stopped."
fi

# UA Mixer Engine
if pgrep -x "UA Mixer Engine" >/dev/null; then
    pkill -TERM -x "UA Mixer Engine"
    sleep 2
    echo "UA Mixer Engine stopped."
else
    echo "UA Mixer Engine already stopped."
fi

# UA Mixer Helper
if pgrep -x "UA Mixer Helper" >/dev/null; then
    pkill -TERM -x "UA Mixer Helper"
    sleep 2

    if pgrep -x "UA Mixer Helper" >/dev/null; then
        pkill -KILL -x "UA Mixer Helper"
        sleep 1
    fi

    if pgrep -x "UA Mixer Helper" >/dev/null; then
        echo "WARNING: UA Mixer Helper is still running."
    else
        echo "UA Mixer Helper stopped."
    fi
else
    echo "UA Mixer Helper already stopped."
fi

echo "Out-of-studio mode complete."
