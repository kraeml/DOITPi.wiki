# Basisimage mit Pandoc und LaTeX
FROM pandoc/extra:latest

# Konfigurierbare Download-URLs für Schriftarten
ARG FIRA_CODE_URL=https://github.com/tonsky/FiraCode/releases/download/6.2/Fira_Code_v6.2.zip
ARG TWEMOJI_URL=https://mirror.math.princeton.edu/pub/CTAN/fonts/twemoji-colr/TwemojiMozilla.ttf

# Systemabhängigkeiten und Tools in einer RUN-Anweisung bündeln, vermeidet zusätzliche Layer
RUN apk --no-cache add \
	font-noto font-twemoji font-terminus font-inconsolata font-dejavu font-noto-cjk font-awesome \
	font-noto-extra font-noto-emoji font-liberation texlive-luatex texlive-xetex texlive-full bash 

RUN apk --no-cache add nodejs npm chromium

# Chrome für Puppeteer installieren (wichtig!)
RUN npx puppeteer browsers install chrome-headless-shell

RUN npm install -g @mermaid-js/mermaid-cli

# Symlink für mmdc erstellen (falls nicht im Pfad)
RUN ln -s /usr/local/bin/mmdc /usr/bin/mmdc
RUN mkdir -p /node_modules/.bin/ && \
    ln -s /usr/local/bin/mmdc /node_modules/.bin/mermaid
# Mermaid-Lua-Filter für Pandoc herunterladen
RUN wget https://raw.githubusercontent.com/Gowa2017/pandoc-dot-mermaid-luafilter/refs/heads/master/dot_mermaid.lua -O /mermaid.lua


COPY eisvogel.latex /usr/local/share/pandoc/templates/eisvogel.latex

ENV MERMAID_BIN=/usr/bin/mmdc
ENV PUPPETEER_CACHE_DIR=/tmp/puppeteer
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser
ENV XDG_CONFIG_HOME=/tmp/.chromium
ENV XDG_CACHE_HOME=/tmp/.chromium

