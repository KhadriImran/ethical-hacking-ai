FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# All terminal tools used in the workshop, pre-installed so students
# never wait on "apt install" during class.
RUN apt-get update && apt-get install -y \
    sudo git curl wget nano vim unzip ca-certificates \
    python3 python3-pip python3-venv pipx \
    nmap whatweb theharvester httrack steghide \
    cmatrix sl hollywood \
    tshark dnsutils net-tools iputils-ping whois \
    && rm -rf /var/lib/apt/lists/*

# Non-root 'student' user with passwordless sudo (same for everyone)
RUN useradd -m -s /bin/bash student \
    && echo "student ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/student \
    && chmod 0440 /etc/sudoers.d/student

# Friendly welcome message in every terminal
COPY motd.sh /etc/profile.d/99-hacklab.sh

USER student
WORKDIR /home/student
