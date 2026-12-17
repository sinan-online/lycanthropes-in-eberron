# Pinned to the "latest" tag as of 2026-12-16, so the build cache doesn't get
# invalidated by upstream moving the floating tag. Re-pin by checking the
# digest `docker pull ghcr.io/dante-ev/texlive:latest` reports.
FROM ghcr.io/dante-ev/texlive@sha256:4cc8e7957e2d5f7f06b8ddeded91fb281dfcf99c28e59d6e69b5c3be57a1e384

RUN apt update && apt install -y \
    git \
    vim \
    zsh \
    aspell \
    hunspell \
    hunspell-en-us \
&& rm -rf /var/lib/apt/lists/*

RUN useradd -m vscode && \
    mkdir -p /home/vscode && \
    chown -R vscode:vscode /home/vscode


WORKDIR /workspace

RUN tlmgr update --self
RUN tlmgr update --all

CMD ["/bin/bash"]