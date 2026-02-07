#!/bin/sh

echo "Reading ports from ports.txt..."
SSH_TUNNEL_ARGS=""

while read -r vps_port local_port; do
    if [ -z "$vps_port" ] || echo "$vps_port" | grep -q "^#"; then
        continue
    fi

    echo "Mapping: VPS :$vps_port <==> Local :$local_port"
    SSH_TUNNEL_ARGS="$SSH_TUNNEL_ARGS -R 0.0.0.0:$vps_port:host.docker.internal:$local_port"

done < /app/ports.txt

echo "Starting autossh..."
exec autossh -M 0 -N \
    -o "StrictHostKeyChecking=no" \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -o "ExitOnForwardFailure=yes" \
    -i "$SSH_KEY_PATH" \
    $SSH_TUNNEL_ARGS \
    $REMOTE_USER@$REMOTE_HOST
