# language: pt
Funcionalidade: Simular financiamento com prestações fixas
  Como cidadão
  Quero simular um financiamento com dados confiáveis
  Para saber quanto vou pagar de juros antes de assinar

  # Tabela de dados: CEN01_quantidade_de_campos
  Esquema do Cenário: CEN01 - Recusar simulação sem exatamente 3 valores
    Dado que estou na simulação de financiamento com prestações fixas
    E informei <qtd> valores: meses "<meses>", taxa "<taxa>", prestação "<prestacao>" e valor financiado "<valor_financiado>"
    Quando solicito o cálculo
    Então vejo a mensagem "Informe 3 valores e pressione o botão 'Calcular' para obter o 4º"
    E nenhum total de financiamento é apresentado

    Exemplos: CEN01_quantidade_de_campos
      | linha | qtd | meses | taxa | prestacao | valor_financiado |
      | 1     | 0   |       |      |           |                  |
      | 2     | 2   | 4     | 1,99 |           |                  |
      | 3     | 4   | 4     | 1,99 | 999       | 1290             |

  # Tabela de dados: CEN02_valores_invalidos
  Esquema do Cenário: CEN02 - Recusar simulação com valores inválidos
    Dado que estou na simulação de financiamento com prestações fixas
    E informei meses "<meses>", taxa "<taxa>", prestação "<prestacao>" e valor financiado "<valor_financiado>"
    Quando solicito o cálculo
    Então vejo uma mensagem de erro por causa de "<motivo>"
    E nenhum total de financiamento é apresentado

    Exemplos: CEN02_valores_invalidos
      | linha | motivo                        | meses | taxa | prestacao | valor_financiado |
      | 1     | letras no lugar de número     | abc   | 1,99 |           | 1290             |
      | 2     | valor financiado negativo     | 4     | 1,99 |           | -1290            |
      | 3     | total pago menor que a dívida | 10    |      | 50        | 1000             |
      | 4     | número de meses quebrado      | 2,5   | 1,99 |           | 1290             |
      | 5     | prestação menor que os juros  |       | 10   | 50        | 1000             |

  # Tabela de dados: CEN03_leitura_da_taxa
  Esquema do Cenário: CEN03 - Calcular a prestação com a taxa que foi digitada
    Dado que estou na simulação de financiamento com prestações fixas
    E informei a taxa "<taxa>", <meses> meses e valor financiado "<valor_financiado>"
    Quando solicito o cálculo
    Então o valor da prestação é "<prestacao_esperada>"

    Exemplos: CEN03_leitura_da_taxa
      | linha | taxa | meses | valor_financiado | prestacao_esperada |
      | 1     | 1,99 | 4     | 1290             | 338,70             |
      | 2     | 1.99 | 4     | 1290             | 338,70             |
      | 3     | 2    | 12    | 5000             | 472,80             |
      | 4     | 0    | 10    | 1000             | 100,00             |
