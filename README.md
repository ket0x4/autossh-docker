# autossh-docker

This project provides a Dockerized autossh client designed to establish and maintain persistent reverse SSH tunnels between a local machine and a remote server (VPS). It allows you to expose services running on your local machine to the internet through a remote host.

## Features

- Persistent SSH tunnels using autossh for automatic reconnection.
- Configuration-driven port mapping via a simple text file.
- Support for multiple port forwards in a single container.
- Uses host.docker.internal to route traffic to the host machine.

## Prerequisites

- Docker and Docker Compose installed on the local machine.
- A remote server (VPS) with SSH access.
- An SSH key pair for passwordless authentication.
- `GatewayPorts yes` configured in `/etc/ssh/sshd_config` on the remote server (required to expose ports to the public internet).

## Configuration

### 1. Port Mappings

Edit the `ports.txt` file to define the ports you want to tunnel. Each line should contain the remote port (on the VPS) and the local port (on your machine), separated by a space.

Example `ports.txt`:
```
# VPS_PORT  LOCAL_PORT
2080        80
2443        443
2022        22
```

### 2. Environment Variables

Create a `.env` file in the project root or set these environment variables in your shell:

- `REMOTE_HOST`: The IP address or domain name of your remote server.
- `REMOTE_USER`: The SSH username on the remote server.
- `LOCAL_SSH_KEY_PATH`: The path to your private SSH key on your host machine (defaults to `~/.ssh/id_ed25519`).

## Usage

1. Configure your port mappings in `ports.txt`.
2. Set your environment variables (e.g., in a `.env` file).
3. Start the tunnel:

```bash
docker compose up -d
```

4. View logs to ensure the connection is established:

```bash
docker compose logs -f
```

## How It Works

- The `Dockerfile` builds an image based on Alpine Linux with `autossh` and `openssh-client`.
- The `run.sh` script parses `ports.txt` and constructs the `-R` (reverse tunnel) arguments for SSH.
- Traffic sent to the remote port on the VPS is forwarded through the tunnel to `host.docker.internal` on the local machine at the specified local port.
- `autossh` monitors the SSH connection and restarts it automatically if it drops.

## Security Note

Ensure that your remote server's firewall (e.g., ufw or iptables) is configured to allow traffic on the specified remote ports if you intend for them to be publicly accessible.