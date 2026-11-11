FROM node:24-bookworm-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
        bash bzip2 ca-certificates curl git gzip ripgrep tar \
        gcc libc6-dev make unzip fd-find \
        libasound2 libasound2-plugins pulseaudio-utils \
  && ln -s /usr/bin/fdfind /usr/local/bin/fd \
  && rm -rf /var/lib/apt/lists/* \
  && printf 'pcm.!default {\n  type pulse\n}\nctl.!default {\n  type pulse\n}\n' > /etc/asound.conf

ARG NVIM_VERSION=stable
RUN case "$(dpkg --print-architecture)" in \
      amd64) NVIM_ARCH=x86_64 ;; \
      arm64) NVIM_ARCH=arm64 ;; \
      *) echo "unsupported arch" >&2; exit 1 ;; \
    esac \
 && curl -fsSL "https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux-${NVIM_ARCH}.tar.gz" \
      | tar -xz -C /opt \
 && ln -s "/opt/nvim-linux-${NVIM_ARCH}/bin/nvim" /usr/local/bin/nvim \
 && mkdir -p /home/node/.local/share/nvim /home/node/.local/state/nvim \
 && chown -R node:node /home/node/.local

RUN npm install -g --ignore-scripts @earendil-works/pi-coding-agent
RUN mkdir -p /home/node/.pi/agent && chown -R node:node /home/node/.pi

USER node
RUN pi install npm:pi-vim
RUN pi install npm:@tintinweb/pi-subagents
RUN pi install npm:@juicesharp/rpiv-i18n
RUN pi install npm:@juicesharp/rpiv-voice

WORKDIR /workspace
ENTRYPOINT ["pi"]
