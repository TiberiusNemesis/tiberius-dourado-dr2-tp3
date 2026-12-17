FROM ubuntu:24.04

ENV container=docker
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        bash \
        bsdextrautils \
        coreutils \
        dbus \
        file \
        less \
        man-db \
        manpages \
        procps \
        systemd \
        systemd-boot \
        systemd-sysv \
        util-linux \
        vim \
        which \
    && rm -rf /var/lib/apt/lists/*

COPY tp3-demo.service /etc/systemd/system/tp3-demo.service

WORKDIR /work

STOPSIGNAL SIGRTMIN+3
CMD ["/sbin/init"]
