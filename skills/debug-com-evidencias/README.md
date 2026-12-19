# Depuração com evidências

A skill `debug-com-evidencias` orienta o Codex e o Claude Code a investigar
bugs de causa incerta. O agente compara a falha com uma execução de controle,
testa explicações concorrentes e indica quais evidências sustentam a conclusão.

## Instalar

Peça ao seu agente que instale a skill usando o endereço da pasta.

```text
Instale esta skill para mim.
https://github.com/alexlopespereira/idp_agentes_ia/tree/main/skills/debug-com-evidencias
```

## Usar

No Codex, mencione `$debug-com-evidencias`. No Claude Code, digite
`/debug-com-evidencias`. Descreva o resultado esperado, o que aconteceu e
em quais condições a falha aparece.

Por exemplo, no Codex, envie uma mensagem como esta.

```text
$debug-com-evidencias Após a atualização, importar o mesmo CSV passou de
2 para 30 segundos. Compare a execução atual com a versão anterior,
identifique onde o tempo aumentou e mostre as evidências antes de alterar o código.
```

Se também pedir uma correção, o agente deve repetir a comparação para
verificar o resultado. Consulte o [protocolo completo](./SKILL.md).

Material de apoio da disciplina **Agentes de IA** — IDP.
