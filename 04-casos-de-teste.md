# 1.4 Casos de teste data driven

Aplicação: [Calculadora do Cidadão, Banco Central do Brasil](https://www3.bcb.gov.br/CALCIDADAO/jsp/index.jsp)

Em cada caso, repito os mesmos passos para cada linha da tabela, mudando só os dados. Os arquivos CSV estão na pasta [dados](dados).

**De onde vêm os dados:** usei os exemplos que aparecem na própria tela do site (CT01 linhas 1 a 4, CT02 e CT03). As linhas 5 e 6 do CT01 são dados meus. Os resultados esperados vêm da conta de juros compostos, que é a mesma informada pelo site.

**Como digitar os valores em reais:** os campos de dinheiro do site têm máscara de moeda, e os dois últimos números viram centavos. Por isso, para seguir as tabelas, os valores em reais precisam ser digitados com os centavos (por exemplo, 935,00 em vez de 935). Sem os centavos, o valor fica 100 vezes menor (BUG-09).

## CT01: Financiamento com prestações fixas

- **Objetivo:** quero confirmar que, quando informo 3 valores, a calculadora encontra o 4º corretamente.
- **Técnica:** partição de equivalência (pelo menos uma linha para cada campo que o site calcula) e valor-limite (1 mês, o menor prazo, na linha 6)
- **Risco coberto:** R1
- **Pré-condição:** estar com a página aberta: https://www3.bcb.gov.br/CALCIDADAO/publico/exibirFormFinanciamentoPrestacoesFixas.do?method=exibirFormFinanciamentoPrestacoesFixas
- **Tabela de dados:** `CT01_financiamento`

**Passos**
1. Clico em "Limpar".
2. Preencho `<meses>`, `<taxa>`, `<prestacao>` e `<valor_financiado>` e deixo em branco o campo marcado como (vazio).
3. Clico em "Calcular".

**Resultado esperado:** o campo `<campo_calculado>` mostra `<resultado_esperado>`. Para a taxa, aceito uma diferença de até 0,0001, porque o próprio site informa que calcula por aproximação.

**Dados: CT01_financiamento**

| linha | meses | taxa | prestacao | valor_financiado | campo_calculado | resultado_esperado |
|---|---|---|---|---|---|---|
| 1 | (vazio) | 1 | 261,50 | 2000 | meses | 8 |
| 2 | 10 | (vazio) | 86 | 750 | taxa | 2,569024 |
| 3 | 4 | 1,99 | (vazio) | 1290 | prestacao | 338,70 |
| 4 | 24 | 1,99 | 935 | (vazio) | valor_financiado | 17.704,57 |
| 5 | 12 | 2 | (vazio) | 5000 | prestacao | 472,80 |
| 6 | 1 | 1 | (vazio) | 1000 | prestacao | 1.010,00 |

## CT02: Valor futuro de um capital

- **Objetivo:** quero confirmar que, quando informo 3 valores, a calculadora encontra o 4º corretamente.
- **Técnica:** partição de equivalência (uma linha para cada campo que o site calcula)
- **Risco coberto:** R1
- **Pré-condição:** estar com a página aberta: https://www3.bcb.gov.br/CALCIDADAO/publico/exibirFormCalculoValorFuturoCapital.do?method=exibirFormCalculoValorFuturoCapital
- **Tabela de dados:** `CT02_valor_futuro`

**Passos**
1. Clico em "Limpar".
2. Preencho `<meses>`, `<taxa>`, `<capital_atual>` e `<valor_final>` e deixo em branco o campo marcado como (vazio).
3. Clico em "Calcular".

**Resultado esperado:** o campo `<campo_calculado>` mostra `<resultado_esperado>`. Para a taxa, aceito uma diferença de até 0,0001, porque o próprio site informa que calcula por aproximação.

**Dados: CT02_valor_futuro**

| linha | meses | taxa | capital_atual | valor_final | campo_calculado | resultado_esperado |
|---|---|---|---|---|---|---|
| 1 | (vazio) | 1,05 | 350 | 449,70 | meses | 24 |
| 2 | 6 | (vazio) | 800 | 950 | taxa | 2,905583 |
| 3 | 7 | 1,5 | (vazio) | 2500 | capital_atual | 2.252,57 |
| 4 | 11 | 0,88 | 500 | (vazio) | valor_final | 550,59 |

## CT03: Aplicação com depósitos regulares

- **Objetivo:** quero confirmar que, quando informo 3 valores, a calculadora encontra o 4º corretamente.
- **Técnica:** partição de equivalência (uma linha para cada campo que o site calcula)
- **Risco coberto:** R1
- **Pré-condição:** estar com a página aberta: https://www3.bcb.gov.br/CALCIDADAO/publico/exibirFormAplicacaoDepositosRegulares.do?method=exibirFormAplicacaoDepositosRegulares
- **Tabela de dados:** `CT03_depositos`

**Passos**
1. Clico em "Limpar".
2. Preencho `<meses>`, `<taxa>`, `<deposito>` e `<valor_final>` e deixo em branco o campo marcado como (vazio).
3. Clico em "Calcular".

**Resultado esperado:** o campo `<campo_calculado>` mostra `<resultado_esperado>`. Para a taxa, aceito uma diferença de até 0,0001, porque o próprio site informa que calcula por aproximação.

**Dados: CT03_depositos**

| linha | meses | taxa | deposito | valor_final | campo_calculado | resultado_esperado |
|---|---|---|---|---|---|---|
| 1 | (vazio) | 1 | 50 | 364,50 | meses | 7 |
| 2 | 9 | (vazio) | 100 | 946,30 | taxa | 1,001659 |
| 3 | 6 | 0,85 | (vazio) | 8500 | deposito | 1.375,17 |
| 4 | 8 | 1,2 | 150 | (vazio) | valor_final | 1.266,65 |
