# Basisimage mit Pandoc und LaTeX
FROM pandoc/extra:latest

# Konfigurierbare Download-URLs für Schriftarten
ARG FIRA_CODE_URL=https://github.com/tonsky/FiraCode/releases/download/6.2/Fira_Code_v6.2.zip
ARG NOTO_EMOJI_URL=https://github.com/googlefonts/noto-emoji/raw/main/fonts/NotoColorEmoji.ttf

# Systemabhängigkeiten und Tools in einer RUN-Anweisung bündeln, vermeidet zusätzliche Layer
RUN apk --no-cache add \
	font-noto font-noto-emoji font-liberation \
	texlive-luatex texlive-xetex bash \
	nodejs npm inkscape wget unzip fontconfig \
	&& mkdir -p /usr/local/share/fonts/fira && \
    	wget -qO- ${FIRA_CODE_URL} > /tmp/fira.zip && \
    	unzip /tmp/fira.zip -d /tmp/fira && \
    	cp /tmp/fira/ttf/*.ttf /usr/local/share/fonts/fira/ && \
    	rm -rf /tmp/fira /tmp/fira.zip \
	&& mkdir -p /usr/share/fonts/noto && \
	wget -q ${NOTO_EMOJI_URL} -O /usr/share/fonts/noto/NotoColorEmoji.ttf && \
   	fc-cache -f -v && \
	npm install --global --production pandoc-filter shelljs twemoji \
	&& rm -rf /var/cache/apk/* /tmp/* /root/.npm

COPY emoji_filter.js /usr/local/bin/
RUN chmod +x /usr/local/bin/emoji_filter.js

ENV NODE_PATH=/usr/local/lib/node_modules \
    PATH="/usr/local/lib/node_modules/.bin:${PATH}"

