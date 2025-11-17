# Basisimage mit Pandoc und LaTeX
FROM pandoc/extra:latest

# Konfigurierbare Download-URLs für Schriftarten
ARG FIRA_CODE_URL=https://github.com/tonsky/FiraCode/releases/download/6.2/Fira_Code_v6.2.zip
ARG TWEMOJI_URL=https://mirror.math.princeton.edu/pub/CTAN/fonts/twemoji-colr/TwemojiMozilla.ttf

# Systemabhängigkeiten und Tools in einer RUN-Anweisung bündeln, vermeidet zusätzliche Layer
RUN apk --no-cache add \
	font-noto font-twemoji font-terminus font-inconsolata font-dejavu font-noto-cjk font-awesome \
	font-noto-extra font-noto-emoji font-liberation texlive-luatex texlive-xetex texlive-full bash 

COPY eisvogel.latex /usr/local/share/pandoc/templates/eisvogel.latex
