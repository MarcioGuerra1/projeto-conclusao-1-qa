# 1.3 Matriz de risco

Aplicação: [Calculadora do Cidadão, Banco Central do Brasil](https://www3.bcb.gov.br/CALCIDADAO/jsp/index.jsp)

**Como calculei:** dei uma nota de 1 (baixo) a 3 (alto) para a chance de acontecer e para o impacto. O risco é uma nota vezes a outra.
**Classificação:** 🔴 Alto: 6 a 9 · 🟡 Médio: 3 a 4 · 🟢 Baixo: 1 a 2

## Matriz

| Probabilidade ↓ / Impacto → | Baixo (1) | Médio (2) | Alto (3) |
|---|---|---|---|
| **Alta (3)** | 🟡 – | 🔴 R3, R4 | 🔴 R2 |
| **Média (2)** | 🟢 R8 | 🟡 R7 | 🔴 R1, R5 |
| **Baixa (1)** | 🟢 – | 🟢 – | 🟡 R6 |

## Riscos, em ordem de prioridade

| ID | Risco | Prob. | Impacto | Nota | Classificação | Testes que cobrem |
|---|---|---|---|---|---|---|
| R2 | Site entender errado um número digitado com ponto, sem avisar | 3 | 3 | 9 | 🔴 Alto | CEN03, exploratório |
| R1 | Resultado da conta errado | 2 | 3 | 6 | 🔴 Alto | CT01, CT02, CT03 |
| R3 | Aceitar valores sem sentido (negativos, total menor que a dívida) | 3 | 2 | 6 | 🔴 Alto | CEN02 |
| R4 | Mensagem de erro que não explica o problema | 3 | 2 | 6 | 🔴 Alto | CEN01, CEN02, CEN03 |
| R5 | Correção por índice com período inválido ou sem dados | 2 | 3 | 6 | 🔴 Alto | Exploratório |
| R7 | Tela difícil de usar no celular | 2 | 2 | 4 | 🟡 Médio | Exploratório |
| R6 | Sistema fora do ar ou lento | 1 | 3 | 3 | 🟡 Médio | Observação durante a execução |
| R8 | Texto ou formatação estranha no resultado | 2 | 1 | 2 | 🟢 Baixo | Exploratório |

## O que decidi

Comecei pelos riscos altos: R1 a R4 viraram casos de teste e cenários, e o R5 eu testei na parte exploratória, junto com R7 e R8. Para o R6, só observei se o site ficava lento. Não fiz teste de carga porque é um serviço público, usado por muita gente.
