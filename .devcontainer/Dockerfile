# Official dev container base: boots reliably in Codespaces, already has a
# non-root 'vscode' user with passwordless sudo, git, curl, python3, zsh prompt.
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive

# Core workshop tools — must be present. Build fails loudly if any is missing.
RUN apt-get update && apt-get install -y --no-install-recommends \
    nmap whatweb httrack steghide \
    tshark dnsutils net-tools iputils-ping whois unzip \
    python3-pip python3-venv pipx \
    && rm -rf /var/lib/apt/lists/*

# Fun / optional tools — best effort, never break the build if one is unavailable.
RUN apt-get update && \
    (apt-get install -y --no-install-recommends theharvester cmatrix sl hollywood || true) && \
    rm -rf /var/lib/apt/lists/*

# Friendly welcome + rules banner in every terminal
COPY motd.sh /etc/profile.d/99-hacklab.sh
