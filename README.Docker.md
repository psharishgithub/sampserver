# SA-MP Server Docker Setup

This project contains a dockerized San Andreas Multiplayer (SA-MP) server with Docker Compose configuration for easy deployment and management.

## Quick Start

### Prerequisites
- Docker and Docker Compose installed
- SA-MP server files (samp03svr, announce, samp-npc)

### Building and Running

1. **Clone/Setup the project:**
   ```bash
   # Ensure all SA-MP server files are present
   ls -la samp03svr announce samp-npc server.cfg
   ```

2. **Configure environment (optional):**
   ```bash
   cp .env.example .env
   # Edit .env file with your server settings
   ```

3. **Start the server:**
   ```bash
   docker compose up --build
   ```

4. **Start in background:**
   ```bash
   docker compose up -d --build
   ```

### Server Configuration

The server can be configured through environment variables or by editing the `server.cfg` file:

#### Environment Variables
- `SAMP_HOSTNAME` - Server name (default: "SA-MP Docker Server")
- `SAMP_MAXPLAYERS` - Maximum players (default: 50)
- `SAMP_RCON_PASSWORD` - RCON password (default: "changeme")
- `SAMP_GAMEMODE` - Game mode to run (default: "grandlarc")
- `SAMP_PASSWORD` - Server password (optional)
- `SAMP_ANNOUNCE` - Announce to master list (default: 0)
- `SAMP_QUERY` - Enable query (default: 1)

#### Default Server Settings
- **Port:** 7777 (UDP/TCP)
- **Max Players:** 50
- **Game Mode:** Grand Larceny (grandlarc)
- **Filter Scripts:** base, gl_actions, gl_property, gl_realtime

### Managing the Server

#### View logs:
```bash
docker compose logs -f samp-server
```

#### Stop the server:
```bash
docker compose down
```

#### Restart the server:
```bash
docker compose restart samp-server
```

#### Access server console (RCON):
Connect to your server IP on port 7777 and use RCON commands.

### File Structure

```
/app/
├── samp03svr          # SA-MP server executable
├── announce           # Announce utility
├── samp-npc           # NPC server
├── server.cfg         # Server configuration
├── gamemodes/         # Game mode files (.amx and .pwn)
├── filterscripts/     # Filter script files
├── include/           # Include files (.inc)
├── npcmodes/          # NPC mode files
├── scriptfiles/       # Script data files
├── logs/              # Server logs (persistent volume)
└── saves/             # Save files (persistent volume)
```

### Persistent Data

The following directories are mounted as persistent volumes:
- `samp-logs` - Server logs
- `samp-scriptfiles` - Script data files
- `samp-saves` - Save files

Data persists between container restarts and updates.

### Networking

- **Port 7777/UDP** - Main SA-MP server port
- **Port 7777/TCP** - TCP for some plugins (if needed)

### Health Monitoring

The container includes a health check that verifies the server is responding on port 7777. Check status with:

```bash
docker compose ps
```

### Troubleshooting

#### Server won't start:
1. Check if SA-MP executable files have correct permissions
2. Verify server.cfg syntax
3. Check Docker logs: `docker compose logs samp-server`

#### Can't connect to server:
1. Verify port 7777 is accessible from outside
2. Check firewall settings
3. Ensure server is bound to 0.0.0.0, not localhost

#### Performance issues:
1. Adjust resource limits in docker-compose.yml
2. Monitor resource usage: `docker stats samp-server`

### Deploying to Production

#### Build for different architectures:
```bash
# For AMD64 (most cloud providers)
docker build --platform=linux/amd64 -t samp-server .

# For ARM64 (Apple Silicon, some cloud instances)
docker build --platform=linux/arm64 -t samp-server .
```

#### Security recommendations:
1. Change default RCON password
2. Use strong server passwords
3. Regularly update the base image
4. Run with restricted resources
5. Use secrets management for sensitive data

#### Push to registry:
```bash
docker tag samp-server your-registry.com/samp-server
docker push your-registry.com/samp-server
```

### Development

#### Local development:
```bash
# Build only
docker compose build

# Run with local changes
docker compose up --build

# Shell access
docker compose exec samp-server /bin/bash
```

#### Debugging:
```bash
# View detailed logs
docker compose logs -f --tail=100 samp-server

# Check container status
docker compose ps

# Inspect volumes
docker volume ls
docker volume inspect sampserver_samp-logs
```

For more details, consult the [Docker documentation](https://docs.docker.com/compose/) and [SA-MP wiki](https://wiki.sa-mp.com/).