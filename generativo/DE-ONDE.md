# De onde vem esta pasta

`generativo/` é uma cópia do motor do [Vídeo generativo](https://github.com/diegofornalha/meu-bot-video-generativo)
(marca `video-generativo-v0.5.2`, commit `6173444`): a cena, o palco (`base/`), as cenas de partida (`exemplos/`), os
contratos, as fotos e a montagem da folha (`quadro.mjs`, `render.mjs`, `navegador.mjs`), os downloads (`fontes.mjs`) e o
fatiador da sprite stacking. Ficou de fora só o que é do Estúdio generativo: `server.mjs` e `ui/`.

Por que uma cópia, e não o Vídeo generativo instalado ao lado: assim a Folha de quadros instala e funciona sozinha,
numa versão do motor que foi testada com ela, e uma mudança no generativo não quebra a folha de ninguém sem aviso. As
bibliotecas baixadas continuam numa pasta só para os dois (`~/.local/share/meu-bot-video/generativo/fontes`), nas mesmas
versões fixas.

Para trazer uma versão nova do motor: copie estes mesmos arquivos do `meu-bot-video-generativo`, atualize a marca e o
commit acima, rode `sh ferramentas/checar.sh` (os testes do motor, `generativo/generativo.test.mjs`, vêm junto) e
gere uma folha em cada motor.
