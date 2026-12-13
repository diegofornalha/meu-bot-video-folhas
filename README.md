# meu-bot-video-folhas

A **Folha de quadros** do [meu-bot](https://github.com/diegofornalha/meu-bot): uma folha de quadros a partir de uma
frase, a história em poucos quadros lado a lado numa imagem só, como um storyboard. O agente escreve a cena por código
olhando fotos dela, o Estúdio confere, fotografa cada quadro e monta a imagem. Não renderiza vídeo, então sai em
minutos. Quatro motores: Three.js + 3DGS, ASCII, Combinado e Sprite stacking.

Módulo `folha-de-quadros`, página **Estúdio de folhas** em `127.0.0.1:8871`. Antes morava em `folhas/` do
[meu-bot-video](https://github.com/diegofornalha/meu-bot-video); o histórico veio junto.

A cena, o palco e as fotos são os do [Vídeo generativo](https://github.com/diegofornalha/meu-bot-video-generativo), numa
cópia em `generativo/` (veja [generativo/DE-ONDE.md](generativo/DE-ONDE.md)). Por isso a Folha de quadros instala e
funciona sozinha, sem o Vídeo generativo instalado. As bibliotecas baixadas ficam numa pasta só para os dois.

## Instalar colando o link

1. No meu-bot, abra **Módulos › Meus módulos › Importar pelo link**.
2. Cole `https://github.com/diegofornalha/meu-bot-video-folhas`.
3. Confira a prévia (nome, descrição, requisitos, porta 8871, versão e commit) e clique em **Instalar**.
4. Abra o **Estúdio de folhas**, escreva o que a folha deve contar, escolha o motor e o número de quadros.

**Atualizar** baixa de novo e mostra o commit novo antes de trocar. **Remover** para a página e apaga a cópia. As folhas
ficam em `~/.local/share/meu-bot-video/folhas`, a mesma pasta de quando o módulo vinha no meu-bot-video, então nada se
perde ao trocar de um para o outro.

Requisitos: Google Chrome (as fotos dos quadros usam o Chrome sem janela), Claude Code, Node 22 ou mais novo e ffmpeg.
Na primeira vez o instalador baixa three 0.187 e Spark 2.4 (MIT, versão fixa) para
`~/.local/share/meu-bot-video/generativo/fontes`; se o Vídeo generativo já baixou, não baixa de novo. Só o motor Sprite
stacking precisa de Python 3.9 ou mais novo (a primeira folha cria um ambiente com Pillow e NumPy, ~60 MB).

## Rodar pelo terminal

```sh
git clone https://github.com/diegofornalha/meu-bot-video-folhas
cd meu-bot-video-folhas
sh modulo-folhas/instalar.sh          # sobe o Estúdio em http://127.0.0.1:8871
sh modulo-folhas/testar.sh            # termina em teste=ok
sh modulo-folhas/desinstalar.sh       # para a página; nunca apaga dados
```

Sem `MODULO_PAGINA_TOKEN` a página abre sem token (só em `127.0.0.1`). Para testar sem tocar no Estúdio de verdade nem
nos seus projetos, use outra porta, outra pasta de dados e pule os downloads:

```sh
D=$(mktemp -d); echo tokenDeTeste > "$D/pagina.token"
export MODULO_DIR="$D" MODULO_PAGINA_TOKEN="$D/pagina.token" MODULO_OPCOES="$D/opcoes.json" MODULO_DADOS="$D/dados" PORTA_DE_TESTE=8894 FOLHAS_SEM_BAIXAR=1
sh modulo-folhas/instalar.sh
open "http://127.0.0.1:8894/?token=tokenDeTeste"
sh modulo-folhas/testar.sh
sh modulo-folhas/desinstalar.sh
```

| Variável | Padrão | Para quê |
|---|---|---|
| `MODULO_DADOS` ou `MEU_BOT_VIDEO_DADOS` | `~/.local/share/meu-bot-video` | onde ficam as folhas (em `folhas/`) e as bibliotecas (em `generativo/fontes`) |
| `MEU_BOT_VIDEO_ENTREGAS` | `entregas` do `config.json` | para onde vai a folha pronta (em `folhas/`) |
| `MODULO_PAGINA_TOKEN` | nenhum | arquivo com o token que a página exige |
| `MODULO_OPCOES` | `~/.local/share/meu-bot/modulos/folha-de-quadros/opcoes.json` | as opções salvas no app |
| `PORTA_DE_TESTE` | `8871` | outra porta, para testar ao lado do Estúdio de verdade |
| `FOLHAS_SEM_BAIXAR` | vazio | `1` não baixa as bibliotecas ao ligar (o Estúdio baixa na primeira folha do motor) |
| `CHROME` | o Google Chrome do sistema | outro Chrome ou Chromium para as fotos |

## O que tem aqui

```
modulos.json            a ficha do módulo (um só), a que o meu-bot lê na prévia
config.json             a pasta de entregas
docs/produto.md         o que o agente pode dizer sobre o meu-bot (tirado de agentesgrok.com)
modulo-folhas/          instalar.sh, desinstalar.sh e testar.sh (o contrato do meu-bot)
folhas/                 o Estúdio: server.mjs, folhas.mjs (pedido, quadros, prompts) e ui/
generativo/             a cópia do motor do Vídeo generativo (cena, palco, fotos, downloads); veja DE-ONDE.md
ferramentas/checar.sh   a prova: sintaxe, JSONs, versão e testes; termina em "erros: 0"
tests/                  o contrato com o meu-bot e uma instalação de verdade numa porta livre
CHANGELOG.md            o que mudou em cada versão
```

## Versões

`x.y.z` em três lugares sempre iguais: `versao` no `modulos.json`, a seção de cima do `CHANGELOG.md` e a marca
`folha-de-quadros-v<versão>` no git (criada sozinha ao mesclar). O que está na `main` é o que o app baixa.

## PR entra sozinha

Como no meu-bot: PR de quem é do repositório entra na `main` sem ninguém apertar botão.

- **Testes** (`testes.yml`) roda o `ferramentas/checar.sh` em toda PR, inclusive de fork, só com leitura e sem segredo.
- **Revisão Claude** (`revisao-pr.yml`) comenta a PR quando ela abre (precisa do segredo `CLAUDE_CODE_OAUTH_TOKEN`).
- **Entrar** (`entrar.yml` + `ferramentas/entrar.mjs`) junta a PR com a `main`, roda a checagem e, passando, mescla e
  cria a marca da versão.
- **Segura a PR:** rascunho, rótulo `nao-mesclar`, "NÃO MESCLAR" no título, conversa da revisão sem resolver, conflito
  ou checagem falhando. PR de fork e PR que mexe em `.github/workflows` entram à mão.

## Licença e terceiros

Código do módulo, inclusive a cópia do motor em `generativo/`: [MIT](LICENSE). Nada de terceiros vem no repositório: o
`generativo/fontes.mjs` baixa, em versão fixa e com a licença junto, [three.js](https://github.com/mrdoob/three.js)
0.187 (MIT), [Spark](https://github.com/sparkjsdev/spark) 2.4 (MIT), a skill
[sprite-stacking](https://github.com/danielwh2/sprite-stacking) (MIT, © 2026 Daniel White) e, se pedida, a
[pixelcore](https://github.com/xikhar/pixelcore) (MIT, © 2026 Shikhar). O `generativo/base/pilha.js` segue a técnica e
os números da sprite-stacking, com o crédito no arquivo.

Como contribuir: [CONTRIBUTING.md](CONTRIBUTING.md).
