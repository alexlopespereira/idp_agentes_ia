# parallel-checkouts

Skill (Claude Code / Codex) para criar **checkouts paralelos** do repositório
atual com `git worktree` — cada um em seu próprio branch e pasta — para rodar
várias sessões de agente de codificação **ao mesmo tempo**.

Baseada na ideia de "checkouts paralelos" (Boris Cherny): *spin up 3–5 git
worktrees*, cada uma com a sua própria sessão do agente, como a maior alavanca de
produtividade no trabalho com agentes.

## Instalar

Peça ao seu agente (Claude Code, Codex, …):

```
instale esta skill pra mim
https://github.com/alexlopespereira/idp_agentes_ia/tree/main/skills/parallel-checkouts
```

## Usar

```
crie 3 checkouts paralelos
```

A skill roda `git worktree add` para cada checkout e mostra como abrir uma sessão
de agente em cada pasta. Ao terminar:

```
limpe os checkouts paralelos
```

Veja [`SKILL.md`](./SKILL.md) para os detalhes e os scripts em
[`scripts/`](./scripts) (PowerShell e Bash).

## Conteúdo

| Arquivo | Para quê |
|---|---|
| `SKILL.md` | Instruções da skill (lidas pelo agente) |
| `scripts/create-worktrees.ps1` / `.sh` | Cria N worktrees em branches/pastas próprios |
| `scripts/cleanup-worktrees.ps1` / `.sh` | Remove as worktrees e (opcional) os branches |

Material de apoio da disciplina **Agentes de IA** — IDP.
