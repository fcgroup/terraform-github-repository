FROM mcr.microsoft.com/vscode/devcontainers/base:ubuntu

COPY --chmod=0755 --chown=1000 "build/" "/build/"

ENV TERM=xterm

RUN /bin/bash -c ./build/build.sh && rm -rf /build

HEALTHCHECK --interval=5m --timeout=3s \
  CMD terraform --version || exit 1

USER vscode
