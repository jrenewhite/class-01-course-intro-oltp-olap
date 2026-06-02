FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    make \
    openssh-server \
    postgresql-client \
    sudo \
  && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash developer \
  && echo "developer:developer" | chpasswd \
  && usermod -aG sudo developer \
  && mkdir -p /var/run/sshd /workspace/session \
  && chown -R developer:developer /workspace/session /home/developer

RUN printf "PasswordAuthentication yes\nPermitRootLogin no\nUsePAM no\n" >> /etc/ssh/sshd_config

WORKDIR /workspace/session

EXPOSE 22

CMD ["/bin/bash", "-lc", "mkdir -p /var/run/sshd && /usr/sbin/sshd && tail -f /dev/null"]
