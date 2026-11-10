---
name: parallel-checkouts
description: >-
  Cria vários checkouts paralelos do repositório atual usando git worktree — cada
  um em seu próprio branch e pasta — para rodar múltiplas sessões de agente de
  codificação ao mesmo tempo (a ideia dos "checkouts paralelos" de Boris Cherny:
  rode 3–5 worktrees em paralelo, cada uma com sua própria sessão). Use quando o
  usuário pedir para "trabalhar em paralelo", "rodar N agentes em paralelo",
  "criar checkouts/worktrees paralelos", "paralelizar tarefas", "limpar os
  checkouts paralelos", ou em inglês "spin up parallel checkouts / git worktrees".
---

# Parallel Checkouts — rode vários agentes em paralelo

## O que esta skill faz

Cria N *working trees* isoladas do repositório atual com `git worktree`, cada uma
em um branch próprio e em uma pasta separada. Você abre uma sessão de agente
(Claude Code, Codex, etc.) em cada pasta e avança em tarefas diferentes **em
paralelo**, sem que um agente sobrescreva o trabalho do outro.

Por que `git worktree` em vez de vários `git clone`:

- Compartilha o mesmo `.git` (objetos e histórico) → **não duplica** o repositório
- Cada working tree tem seu **próprio HEAD/branch** → trocar de branch em uma não
  reescreve os arquivos das outras
- Mais leve que clones completos e com limpeza em um comando

## Quando usar

- Várias tarefas independentes que podem avançar ao mesmo tempo
- "Enquanto um agente pensa, outro executa" (reduz tempo ocioso)
- Explorar abordagens concorrentes para o mesmo problema em branches separados

## Como usar (passo a passo para o agente)

1. Confirme que o diretório atual é um repositório git
   (`git rev-parse --show-toplevel`). Se não for, avise o usuário e pare.
2. Sugira ao usuário **commitar ou dar stash** no trabalho atual antes de começar.
3. Defina os parâmetros (pergunte ou use os defaults):
   - **quantos** checkouts paralelos (default: `3`)
   - um **prefixo** para branches/pastas (default: `par`)
   - o **branch base** de onde partir (default: branch atual)
4. Rode o script da plataforma a partir da raiz do repositório:
   - **Windows / PowerShell:**
     ```powershell
     ./skills/parallel-checkouts/scripts/create-worktrees.ps1 -Count 3 -Prefix par
     ```
   - **macOS / Linux / Git Bash:**
     ```bash
     ./skills/parallel-checkouts/scripts/create-worktrees.sh 3 par
     ```
   (Se a skill estiver instalada em outro caminho, ajuste o caminho do script.)
5. Mostre a tabela de worktrees criadas (`git worktree list`) e, para cada uma,
   como abrir uma sessão de agente, por exemplo:
   ```
   cd ../<repo>-worktrees/par-1 && claude
   ```
6. Dica: combine com `/grill-me` por tarefa — especifique cada tarefa antes de
   paralelizar o trabalho.

## Limpeza

Quando terminar, remova as worktrees (e opcionalmente os branches):

- **PowerShell:** `./skills/parallel-checkouts/scripts/cleanup-worktrees.ps1 -Prefix par`
- **Bash:** `./skills/parallel-checkouts/scripts/cleanup-worktrees.sh par`

Isso roda `git worktree remove` em cada pasta `par-*` e `git worktree prune`.
Acrescente `-DeleteBranches` (ps1) / `--delete-branches` (sh) para também apagar os
branches `par/*` que ficaram sem uso.

## Boas práticas

- Faça commit/stash do trabalho atual antes de criar as worktrees.
- Um branch por worktree; evite editar o mesmo arquivo em duas worktrees ao mesmo
  tempo.
- Nomeie branches por tarefa quando fizer sentido (`par/login`, `par/export`) em
  vez de apenas números — use o parâmetro de prefixo.
- As worktrees ficam em `../<repo>-worktrees/`, **fora** da árvore do repositório,
  para não serem versionadas por engano.
