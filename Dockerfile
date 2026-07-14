FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server \
    sudo \
    python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash ansible \
    && echo "ansible:ansible" | chpasswd \
    && echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible \
    && chmod 0440 /etc/sudoers.d/ansible

RUN mkdir -p /run/sshd \
    && ssh-keygen -A \
    && printf "PasswordAuthentication yes\nPermitRootLogin no\n" \
       > /etc/ssh/sshd_config.d/00-ansible.conf

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D", "-e"]