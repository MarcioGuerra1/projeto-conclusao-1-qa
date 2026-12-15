# 1.6 e 1.7 Defeitos encontrados

Aplicação: [Calculadora do Cidadão, Banco Central do Brasil](https://www3.bcb.gov.br/CALCIDADAO/jsp/index.jsp)

Ambiente: [NAVEGADOR E VERSÃO], Windows, [DATA DA EXECUÇÃO]

Não usei um documento com as regras de validação do site. Por isso, quando digitei dados inválidos, considerei como esperado o que faz sentido em um financiamento de verdade.

## Execução dos casos e cenários (1.6)

### BUG-01: Taxa digitada com ponto (1.99) é calculada como 199%

- **Severidade:** Alta
- **Origem:** CEN03, linha 2
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses, taxa 1.99 e valor financiado 1290. 3) Cliquei em Calcular.
- **O que eu esperava:** Prestação de 338,70 ou uma mensagem pedindo para usar vírgula.
- **O que aconteceu:** Taxa vira 199,000000%, prestação de 2.599,63 e juros de 9.108,52, sem nenhum aviso.
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-02: Valor financiado negativo é aceito

- **Severidade:** Média
- **Origem:** CEN02, linha 2
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses, taxa 1,99 e valor financiado -1290. 3) Cliquei em Calcular.
- **O que eu esperava:** Mensagem de erro, porque não existe financiamento de valor negativo.
- **O que aconteceu:** Prestação de -338,70 e total de -1.354,80, com -64,80 de juros.
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-03: Juros negativos quando o total pago é menor que a dívida

- **Severidade:** Média
- **Origem:** CEN02, linha 3
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 10 meses, prestação 50 e valor financiado 1000. 3) Cliquei em Calcular.
- **O que eu esperava:** Mensagem avisando que as prestações não pagam o valor financiado.
- **O que aconteceu:** Taxa de -10,956030% e o texto "sendo -500,00 de juros".
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-04: Número de meses quebrado é aceito

- **Severidade:** Baixa
- **Origem:** CEN02, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 2,5 meses, taxa 1,99 e valor financiado 1290. 3) Cliquei em Calcular.
- **O que eu esperava:** Mensagem pedindo um número inteiro de meses, porque a prestação é mensal.
- **O que aconteceu:** Calcula prestação de 534,06 para "2,50 parcelas".
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-05: Taxa de 0% é tratada como campo vazio

- **Severidade:** Média
- **Origem:** CEN03, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 10 meses, taxa 0 e valor financiado 1000. 3) Cliquei em Calcular.
- **O que eu esperava:** Prestação de 100,00, porque 1000 em 10 vezes sem juros dá 100. Ou uma mensagem dizendo que não aceita taxa zero.
- **O que aconteceu:** Mensagem "Informe 3 valores e pressione o botão 'Calcular' para obter o 4º", mas eu tinha informado os 3.
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-06: Diferença de 1 centavo no valor financiado

- **Severidade:** Baixa
- **Origem:** CT01, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 24 meses, taxa 1,99 e prestação 935. 3) Cliquei em Calcular.
- **O que eu esperava:** 17.704,57. No Excel, a conta é =VP(1,99%;24;-935).
- **O que aconteceu:** 17.704,56. Os juros também mudaram 1 centavo: 4.735,44 em vez de 4.735,43.
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

## Testes exploratórios (1.7)

### BUG-07: Valor digitado com ponto decimal (1290.50) vira 129.050,00

- **Severidade:** Alta
- **Origem:** EXP-01
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses, taxa 1,99 e valor financiado 1290.50. 3) Cliquei em Calcular.
- **O que eu esperava:** Que o site usasse 1.290,50 ou avisasse que o formato estava errado.
- **O que aconteceu:** Valor financiado vira 129.050,00 e a prestação, 33.883,40, sem aviso.
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]

### BUG-08: Número de parcelas aparece com casas decimais

- **Severidade:** Baixa
- **Origem:** EXP-02
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses, taxa 1,99 e valor financiado 1290. 3) Cliquei em Calcular e li a frase do resultado.
- **O que eu esperava:** "O total desse financiamento de 4 parcelas...".
- **O que aconteceu:** "O total desse financiamento de 4,00 parcelas...".
- **Evidência:** [COLE O LINK DO VÍDEO E O MINUTO]
