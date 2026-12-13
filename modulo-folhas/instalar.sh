#!/bin/sh
# Sobe a página do Estúdio de folhas só em 127.0.0.1:8871 (contrato da "pagina" no modulos.json do meu-bot). A cena,
# o palco e as fotos são os do Estúdio generativo, numa cópia em generativo/ (ver generativo/DE-ONDE.md), e as
# bibliotecas dos motores também (three, Spark e a skill sprite-stacking, em versão fixa, em
# MEU_BOT_VIDEO_DADOS/generativo/fontes, a mesma pasta do Vídeo generativo): baixa as que faltarem.
# MODULO_PAGINA_TOKEN = arquivo com o token da página.
# Os dados ficam em MEU_BOT_VIDEO_DADOS/folhas (padrão ~/.local/share/meu-bot-video/folhas).
# MODULO_DADOS, se vier, vale no lugar de MEU_BOT_VIDEO_DADOS. Para testar sem mexer no Estúdio de verdade:
# PORTA_DE_TESTE=8892 (outra porta) e FOLHAS_SEM_BAIXAR=1 (não baixa nada agora).
set -e
DIR=$(cd "$(dirname "$0")/.." && pwd)
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"
DADOS=${MODULO_DADOS:-${MEU_BOT_VIDEO_DADOS:-$HOME/.local/share/meu-bot-video}}
export MEU_BOT_VIDEO_DADOS="$DADOS"
PORTA=${PORTA_DE_TESTE:-8871}; export PORTA
mkdir -p "$DADOS/folhas"
# o que não baixar agora baixa na primeira folha do motor: a página sobe do mesmo jeito
[ -n "${FOLHAS_SEM_BAIXAR:-}" ] || node "$DIR/generativo/fontes.mjs" || echo "aviso: não consegui baixar as bibliotecas agora; o Estúdio tenta de novo na primeira folha"
# Vigia da página: um laço em volta do node que o sobe de novo se ele sair (erro, falta de memória). O PID do laço fica em
# $DADOS/folhas/server.pid: o instalador e o desinstalador param o laço antes da página, senão ele subiria uma
# página velha por cima da nova.
PIDF="$DADOS/folhas/server.pid"
[ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null || true
kill $(lsof -tiTCP:"$PORTA" -sTCP:LISTEN) 2>/dev/null || true
nohup sh -c 'echo $$ >"$1"; while :; do node "$2"; echo "[vigia] a página saiu (código $?); volta em 3 s"; sleep 3; done' vigia "$PIDF" "$DIR/folhas/server.mjs" >"$DADOS/folhas/server.log" 2>&1 &
echo "estudio-folhas=no-ar porta=$PORTA"
