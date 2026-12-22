# DocsFab evaluation image. Linux + Bubblewrap, because DocsFab's required checks need them.
FROM node:24-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends git bubblewrap python3 ca-certificates jq time && rm -rf /var/lib/apt/lists/*
# Pinned to the public export commit we reviewed (2026-10-21).
ARG DOCSFAB_SHA=7c7c950
RUN git clone https://github.com/NVIDIA-AI-Blueprints/docsfab /opt/docsfab && cd /opt/docsfab && git checkout ${DOCSFAB_SHA}
WORKDIR /opt/docsfab
# Timed on purpose: install time is part of the evaluation.
RUN bash -c 'time npm --prefix packages/runtime ci' 2>&1 | tail -40
RUN bash -c 'time npm install --global ./packages/runtime' 2>&1 | tail -20
RUN useradd -m -s /bin/bash eval && mkdir -p /work /state && chown -R eval:eval /work /state /opt/docsfab
USER eval
WORKDIR /work
RUN docsfab --version
