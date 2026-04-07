FROM ubuntu:22.04

ARG BUILD_DATE

LABEL org.opencontainers.image.title="OnePAM Playground — RDP" \
      org.opencontainers.image.description="Ubuntu XRDP + Cinnamon desktop sandbox for the OnePAM playground. Isolated RDP target for testing desktop session recording, clipboard policies, keystroke logging, and just-in-time credential provisioning. Multi-session, 24-bit color." \
      org.opencontainers.image.vendor="OnePAM" \
      org.opencontainers.image.authors="OnePAM <support@onepam.com>" \
      org.opencontainers.image.url="https://onepam.com" \
      org.opencontainers.image.source="https://onepam.com" \
      org.opencontainers.image.documentation="https://onepam.com/docs" \
      org.opencontainers.image.licenses="Proprietary" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.base.name="ubuntu:22.04" \
      org.opencontainers.image.ref.name="onepam/playground-rdp"

ENV DEBIAN_FRONTEND=noninteractive

# Cinnamon provides a Windows-like desktop (bottom taskbar, start menu) so
# customers immediately recognise the environment without confusion.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        xrdp \
        cinnamon-desktop-environment \
        cinnamon-session \
        dbus-x11 \
        nemo \
        gnome-terminal && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash demo && \
    echo "cinnamon-session" > /home/demo/.xsession && \
    chown demo:demo /home/demo/.xsession

# Multi-session: each connection gets its own desktop, even for the same user.
RUN sed -i 's/^max_bpp=.*/max_bpp=24/' /etc/xrdp/xrdp.ini && \
    adduser xrdp ssl-cert && \
    sed -i 's/^MaxSessions=.*/MaxSessions=20/' /etc/xrdp/sesman.ini && \
    sed -i 's/^Policy=.*/Policy=Separate/' /etc/xrdp/sesman.ini

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENV DEMO_USER=demo
ENV DEMO_PASSWORD=demo

EXPOSE 3389

CMD ["/entrypoint.sh"]
