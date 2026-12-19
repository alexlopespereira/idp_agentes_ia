---
name: debug-com-evidencias
description: Investigue bugs não triviais e valide a causa raiz com evidências de execução. Use em regressões de causa incerta, falhas intermitentes, travamentos, vazamentos de memória, degradação de desempenho ou quando várias causas explicam o mesmo sintoma. Dispense o protocolo para erros locais de causa evidente e já demonstrada.
---

# Depuração com evidências

## Delimite a falha

- Registre o comportamento esperado, o observado e as condições em que divergem. Confira versão, ambiente, configuração, entrada e janela de tempo dos dados disponíveis.
- Comece pelo relato e pelas evidências de execução. Associe cada fato à sua fonte verificável, como comando e resultado, teste, trecho de log ou identificador de trace. O código ajuda a localizar mecanismos possíveis. Confira quais caminhos foram executados.
- Use os acessos já autorizados. Prefira consultas somente leitura e omita segredos e dados pessoais dos registros e da resposta.

## Escolha um controle e encontre as diferenças

Compare a falha com uma execução semelhante que varie, se possível, em um único fator. Use a última versão funcional, a mesma entrada com a funcionalidade desativada ou até outra falha de causa conhecida. Verifique se o controle está livre do defeito investigado. Registre diferenças inevitáveis que possam afetar a comparação.

Procure sinais que se repetem nos casos afetados e diferem do controle. Priorize os que eliminam mais explicações. Por exemplo, um aumento de latência admite muitas causas. Uma consulta DNS que passa de 5 para 400 endereços direciona a investigação para a descoberta de serviços e o roteamento.

## Tente refutar a explicação mais promissora

1. Separe observações de inferências. Quando houver hipóteses concorrentes, monte uma matriz com uma linha por hipótese e uma coluna por fato. Marque cada relação como compatível, contraditória ou desconhecida.
2. Antes de testar, diga o que espera observar se a hipótese estiver correta e qual resultado a derrubaria. Escolha a medição mais simples que diferencie as alternativas e execute-a.
3. Confronte a hipótese com **todos** os fatos, inclusive os que permaneceram iguais no controle. Descarte explicações contraditas por evidências confiáveis. Se várias causas atuarem juntas, identifique o que cada uma explica e o que ficaria sem explicação ao removê-la.
4. Se nenhuma explicação se sustentar, confira a coleta e refine as hipóteses. Se várias sobreviverem, busque um sinal mais específico em outra camada, como perfil de memória, tráfego ou estado do processo. Colete o que estiver ao alcance antes de pedir dados ao usuário.

## Valide a reprodução e a correção

- Tente reproduzir a falha em ambiente seguro. Verifique se a reprodução exibe o sinal que melhor distingue o incidente original. Um mesmo timeout pode ocorrer antes do envio de uma requisição ou depois de uma rejeição. Se os sinais divergirem, investigue a discrepância antes de aceitar a reprodução.
- Se o incidente for irreproduzível, cruze registros independentes e indique o limite da conclusão. Quando faltar evidência decisiva, apresente a hipótese como provisória e especifique a próxima medição e como interpretar seus resultados. Evite correções especulativas.
- Se a tarefa incluir corrigir o bug, aplique a menor mudança que trate o mecanismo demonstrado. Repita a comparação nas mesmas condições. Confirme que o sinal anômalo desapareceu, que o comportamento esperado voltou e que o controle continua estável. Quando viável, deixe um teste de regressão que falhe antes da mudança e passe depois.

Na resposta, vincule a conclusão às evidências decisivas, resuma o que foi verificado e explicite o que permanece incerto. Diferencie uma mitigação de uma correção confirmada.
