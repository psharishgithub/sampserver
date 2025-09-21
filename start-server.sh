#!/bin/bash
# SA-MP Server Startup Script

# Wait for any dependencies
echo "Starting SA-MP server..."

# Set default values if environment variables are not set
export SAMP_HOSTNAME=${SAMP_HOSTNAME:-"SA-MP Docker Server"}
export SAMP_MAXPLAYERS=${SAMP_MAXPLAYERS:-50}
export SAMP_RCON_PASSWORD=${SAMP_RCON_PASSWORD:-"changeme"}
export SAMP_GAMEMODE=${SAMP_GAMEMODE:-"grandlarc"}

# Create logs directory if it doesn't exist
mkdir -p /app/logs

# Update server.cfg with environment variables if needed
if [ ! -z "$SAMP_HOSTNAME" ]; then
    sed -i "s/hostname .*/hostname $SAMP_HOSTNAME/" /app/server.cfg
fi

if [ ! -z "$SAMP_MAXPLAYERS" ]; then
    sed -i "s/maxplayers .*/maxplayers $SAMP_MAXPLAYERS/" /app/server.cfg
fi

if [ ! -z "$SAMP_RCON_PASSWORD" ]; then
    sed -i "s/rcon_password .*/rcon_password $SAMP_RCON_PASSWORD/" /app/server.cfg
fi

if [ ! -z "$SAMP_GAMEMODE" ]; then
    sed -i "s/gamemode0 .*/gamemode0 $SAMP_GAMEMODE 1/" /app/server.cfg
fi

echo "Server configuration updated"
echo "Starting SA-MP server with the following settings:"
echo "Hostname: $SAMP_HOSTNAME"
echo "Max Players: $SAMP_MAXPLAYERS"
echo "Game Mode: $SAMP_GAMEMODE"

# Start the SA-MP server
exec ./samp03svr
