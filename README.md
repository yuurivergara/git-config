# git-config

Minha configuração base de git para máquinas Ubuntu.

Os arquivos ficam aqui **sem o ponto** na frente (`gitconfig`, não `.gitconfig`)
para ficarem visíveis no repositório. O `install.sh` cuida de copiar com o nome
certo para o `$HOME`.

## Conteúdo

| Arquivo             | Destino               | O que faz                                        |
| ------------------- | --------------------- | ------------------------------------------------ |
| `gitconfig`         | `~/.gitconfig`        | Configuração principal: identidade, rebase, diff, aliases |
| `gitignore_global`  | `~/.gitignore_global` | Lixo de editor/SO que nunca deve entrar num commit |
| `install.sh`        | —                     | Copia os dois, com backup do que já existia      |
| `.gitattributes`    | —                     | Força LF, para o script não quebrar no Linux     |

## Instalação

```bash
git clone git@github.com:yuurivergara/git-config.git
cd git-config
bash install.sh
```

> Use `bash install.sh`, e não `./install.sh`. O repositório é mantido a partir
> de uma máquina Windows, que não preserva o bit de execução dos arquivos.

Depois preencha a identidade:

```bash
git config --global user.email "seu.email@empresa.com"
git config --global user.name  "Seu Nome Completo"
git config --list --show-origin        # conferir de onde veio cada valor
```

## Requisitos

Git **2.38+** (Ubuntu 24.04 traz o 2.43). Versões mais antigas não conhecem
`merge.conflictstyle = zdiff3`, `push.autoSetupRemote` e `rebase.updateRefs`.
Confira com `git --version`.

## Decisões que dependem do time

Duas linhas do `gitconfig` são convenção de equipe, não preferência pessoal.
Ao entrar num projeto novo, confirme antes de deixar como está:

- `pull.rebase = true` — se a equipe usa merge, troque para `false`.
- assinatura de commits — a seção `[gpg]` está comentada; ative só se a
  organização exigir commits *Verified*.

## Aviso

Este repositório guarda **apenas o template, com placeholders**. Nunca comite
aqui a versão preenchida com e-mail corporativo, caminho de chave, host interno
ou token — principalmente se o repositório for público.
