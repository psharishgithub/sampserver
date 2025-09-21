# SA-MP Server Dockerfile
# This builds a containerized San Andreas Multiplayer server

FROM ubuntu:20.04 AS base

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    libstdc++6 \
    libc6 \
    netcat \
    && rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /app

# Copy SA-MP server files
COPY samp03svr /app/samp03svr
COPY announce /app/announce
COPY samp-npc /app/samp-npc
COPY server.cfg /app/server.cfg

# Copy game content
COPY gamemodes/ /app/gamemodes/
COPY filterscripts/ /app/filterscripts/
COPY include/ /app/include/
COPY npcmodes/ /app/npcmodes/
COPY scriptfiles/ /app/scriptfiles/

# Make server executable
RUN chmod +x /app/samp03svr
RUN chmod +x /app/announce
RUN chmod +x /app/samp-npc

# Create non-root user for security
RUN useradd -m -s /bin/bash samp

# Create necessary directories and set permissions
RUN mkdir -p /app/logs /app/saves && \
    chown -R samp:samp /app

# Switch to non-root user
USER samp

# Expose SA-MP port
EXPOSE 7777/udp
EXPOSE 7777/tcp

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD nc -u -z localhost 7777 || exit 1

# Start the SA-MP server
ENTRYPOINT ["./samp03svr"]
