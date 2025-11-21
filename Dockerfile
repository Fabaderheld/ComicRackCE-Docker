# ------------------------------------------------------------
# ComicRackCE on Selkies (Ubuntu Noble 24.04)
# ------------------------------------------------------------
FROM ghcr.io/linuxserver/baseimage-selkies:ubuntunoble

# --- System setup ------------------------------------------------------------
# Enable i386 architecture and install Wine (32+64), Winetricks, Mono, and helpers
RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --install-recommends \
        wget \
        gnupg \
        software-properties-common \
        apt-transport-https \
        xvfb \
        unzip \
        winetricks && \
    mkdir -pm755 /etc/apt/keyrings && \
    wget -O /etc/apt/keyrings/winehq.key https://dl.winehq.org/wine-builds/winehq.key && \
    echo "deb [signed-by=/etc/apt/keyrings/winehq.key] https://dl.winehq.org/wine-builds/ubuntu/ noble main" \
      > /etc/apt/sources.list.d/winehq.list && \
    apt-get update && \
    apt-get install -y --install-recommends \
	winehq-stable \
        wine32 \
        wine64 \
        wine32-preloader \
        libwine:amd64 \
        libwine:i386 \
        winetricks && \
    rm -rf /var/lib/apt/lists/*

# --- Wine environment --------------------------------------------------------
ENV WINEPREFIX=/data/.wine
#ENV DISPLAY=:99

# Create persistent mount points
RUN mkdir -p /data /comics && \
    chmod -R 777 /data /comics

# --- Download & setup ComicRackCE --------------------------------------------
RUN wget -L --content-disposition \
      "https://github.com/maforget/ComicRackCE/releases/download/nightly/ComicRackCE_nightly.zip" \
      -O /tmp/ComicRackCE.zip && \
    unzip -o /tmp/ComicRackCE.zip -d /opt/ComicRackCE || true && \
    rm /tmp/ComicRackCE.zip


# --- Prepare persistent mounts ---
RUN mkdir -p /data /comics && chmod -R 777 /data /comics


# --- Copy startup script into correct autostart location ---
COPY root/ /
COPY opt/start-comicrack.sh /opt/

RUN chmod +x /opt/start-comicrack.sh /defaults/autostart

