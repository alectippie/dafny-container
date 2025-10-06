FROM mcr.microsoft.com/devcontainers/dotnet:8.0

ARG DAFNY_VERSION=4.11.0
ARG DAFNY_ZIP=dafny-${DAFNY_VERSION}-x64-ubuntu-22.04.zip

RUN set -eux; \
    # Some base images no longer have sources.list, only debian.sources.
    # Don’t fail if either is missing.
    rm -f /etc/apt/sources.list.d/yarn.list || true; \
    if [ -f /etc/apt/sources.list ]; then \
        sed -i 's|http://deb.debian.org|https://deb.debian.org|g' /etc/apt/sources.list; \
    fi; \
    if [ -f /etc/apt/sources.list.d/debian.sources ]; then \
        sed -i 's|http://|https://|g' /etc/apt/sources.list.d/debian.sources; \
    fi; \
    apt-get update; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates curl unzip z3 git; \
    curl -fsSL -o /tmp/dafny.zip "https://github.com/dafny-lang/dafny/releases/download/v${DAFNY_VERSION}/${DAFNY_ZIP}"; \
    unzip -q /tmp/dafny.zip -d /opt; \
    # Detect extracted dir robustly (handles /opt/dafny or /opt/dafny-*)
    DDIR="$(find /opt -maxdepth 1 -type d -regex '.*/dafny.*' | head -n 1)"; \
    if [ -z "${DDIR}" ]; then echo 'Dafny folder not found after unzip' >&2; exit 1; fi; \
    if [ "${DDIR}" != "/opt/dafny" ]; then mv "${DDIR}" /opt/dafny; fi; \
    LCH="$(find /opt/dafny -maxdepth 1 -type f -name 'dafny' | head -n 1)"; \
    if [ -z "${LCH}" ]; then echo 'Dafny launcher not found' >&2; exit 1; fi; \
    ln -sf "${LCH}" /usr/local/bin/dafny; \
    rm -rf /var/lib/apt/lists/* /tmp/dafny.zip

RUN set -eux; dafny --version; z3 -version
