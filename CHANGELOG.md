# Changelog do Folha de quadros

A versão vale aqui, no `modulos.json` (módulo `folha-de-quadros`) e na marca `folha-de-quadros-v<versão>` do git. Até a 0.2.0 o módulo
morava no repositório [meu-bot-video](https://github.com/diegofornalha/meu-bot-video), em `folhas/`.

## 0.2.2 — 2026-12-13

### Corrigido
- Com um atalho (link simbólico) no caminho do módulo, o instalador não baixava as bibliotecas dos motores e o teste
  não dizia o que faltava (no macOS, `/var` aponta para `/private/var`). A cópia do motor em `generativo/` passa a ser a
  do `video-generativo-v0.5.2`, que compara os caminhos reais.

## 0.2.1 — 2026-12-13

### Mudou
- **Repositório próprio**: o Folha de quadros passa a morar em `diegofornalha/meu-bot-video-folhas` e se instala colando o link em
  Módulos › Meus módulos. O id (`folha-de-quadros`), a porta (8871) e a pasta dos dados (`~/.local/share/meu-bot-video/folhas`)
  são os mesmos: os projetos de antes continuam lá.
- Para testar sem tocar no Estúdio de verdade, os scripts aceitam `PORTA_DE_TESTE` (outra porta) e `MODULO_DADOS` (outra
  pasta de dados) e `FOLHAS_SEM_BAIXAR=1` (não baixa nada ao ligar).
- A cena, o palco e as fotos do Vídeo generativo vêm numa cópia em `generativo/` (do `video-generativo-v0.5.1`, ver
  `generativo/DE-ONDE.md`): a Folha de quadros instala e funciona sem o Vídeo generativo instalado. As bibliotecas
  baixadas continuam numa pasta só para os dois. O resumo do produto que o agente lê (`docs/produto.md`) também vem
  junto.

## 0.2.0 — 2026-12-09

### Novo
- **Barra de andamento e tempo decorrido** em cada folha em produção: a barra corre enquanto o agente e a
  conferência trabalham, e o relógio conta desde que o trabalho da vez começou.

## 0.1.0 — 2026-12-08

### Novo
- Módulo novo, **Folha de quadros**: você escreve uma frase e recebe a história em poucos quadros lado a lado, numa
  imagem só, como um storyboard. Não há vídeo para renderizar, então a folha sai em minutos.
- Você escolhe o motor (Three.js + 3DGS, ASCII, Combinado ou Sprite stacking), o formato de cada quadro (vertical,
  horizontal ou quadrado) e quantos quadros a folha tem, de 2 a 12.
- O agente escreve a cena olhando fotos dela; o Estúdio confere cada quadro (erro, quadro vazio, quadro repetido) e
  pede a correção ao agente antes de montar a imagem.
- A folha pronta vem com o que se vê em cada quadro. O número do quadro abre ele sozinho, em tamanho cheio.
- "Pedir ajuste" muda a folha em uma frase e guarda as versões anteriores. "Baixar a folha" e "Salvar em uma pasta…"
  levam a imagem para onde você quiser; uma cópia fica em `<entregas>/folhas`.

### Saiba antes de usar
- Cada folha usa o Claude deste computador por alguns minutos (no Sprite stacking, de 10 a 25).
- O motor pixel art do Vídeo generativo não faz folha nesta versão.
- As bibliotecas dos motores são as mesmas do Vídeo generativo: quem já o usa não baixa nada de novo.
