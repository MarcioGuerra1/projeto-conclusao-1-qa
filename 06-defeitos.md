# 1.6 e 1.7 Defeitos encontrados

Aplicação: [Calculadora do Cidadão, Banco Central do Brasil](https://www3.bcb.gov.br/CALCIDADAO/jsp/index.jsp)

Ambiente: Google Chrome 159.0.8154.107 (64 bits), Windows, dezembro de 2026 (gravações de 17 e 18/12/2026)

Não usei um documento com as regras de validação do site. Por isso, quando digitei dados inválidos, considerei como esperado o que faz sentido em um financiamento de verdade.

## Vídeos da execução

| Teste | Vídeo | Resultado |
|---|---|---|
| CT01 | [Loom](https://www.loom.com/share/2bf1b54d56cb41b3a58fe6aa0cc008c9) | 5 linhas passaram, 1 falhou (BUG-06) |
| CT01, linha 4 (repetição) | [Loom](https://www.loom.com/share/0761aa7e23f049638fde940a17101c91) | BUG-06 |
| CT02 | [Loom](https://www.loom.com/share/af7f981b129c4727bd34ae1c712604e8) | 4 linhas passaram |
| CT03 | [Loom](https://www.loom.com/share/e847fdb70df6433f8fed5f528b300d15) | 4 linhas passaram |
| CEN01 | [Loom](https://www.loom.com/share/a533c884326a4daaabbf24bd19b67e0a) | 3 linhas passaram, encontrei o BUG-10 |
| CEN02 | [Loom, parte 1](https://www.loom.com/share/8d42fec941db4ab6a903fb551da0891b) e [parte 2](https://www.loom.com/share/c71ff38d57694028adb89f9927c80ea6) | 2 linhas passaram, 3 falharam (BUG-02, BUG-03 e BUG-04) |
| CEN03 | [Loom](https://www.loom.com/share/96345c34c4294a29a6e25be8690fa71e) | 2 linhas passaram, 2 falharam (BUG-01 e BUG-05) |
| EXP-01 e EXP-02 | [Loom](https://www.loom.com/share/aa01f537208641cbb1ffd266c66597fc) | BUG-07 e BUG-08 |
| EXP-03 | [Loom](https://www.loom.com/share/3a6f95f394914bb082a7abd5cff9723b) | Sem defeito. Uma sugestão de melhoria |
| EXP-04 | [Loom](https://www.loom.com/share/99fb2751dd4043ebb63ed5689daddc24) | BUG-11 |
| EXP-05 | [Loom](https://www.loom.com/share/82aaf82fb16d461e908e81b05b85d4ca) | Sem defeito |

## Execução dos casos e cenários (1.6)

### BUG-01: Taxa digitada com ponto (1.99) é calculada como 199%

- **Severidade:** Alta
- **Origem:** CEN03, linha 2
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses. 3) No campo da taxa, digitei 1.99, com ponto. 4) Informei o valor financiado de 1.290,00. 5) Cliquei em Calcular.
- **O que eu esperava:** Prestação de 338,70 ou uma mensagem pedindo para usar vírgula.
- **O que aconteceu:** O campo não aceitou o ponto e ficou com 199 (minuto 1:47). O site calculou com taxa de 199,000000%, prestação de 2.599,63 e juros de 9.108,52, sem nenhum aviso (minuto 2:14).
- **Evidência:** [BUG-01.png](evidencias/BUG-01.png) e [vídeo do CEN03](https://www.loom.com/share/96345c34c4294a29a6e25be8690fa71e), minutos 1:47 e 2:14

### BUG-02: Valor financiado negativo é aceito quando colado com o mouse

- **Severidade:** Média
- **Origem:** CEN02, linha 2
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses e taxa 1,99. 3) No valor financiado, tentei digitar o sinal de menos e colar -1290 com Ctrl + V. Nas duas vezes, o campo não aceitou. 4) Colei -1290 com o botão direito do mouse → Colar. 5) Cliquei em Calcular.
- **O que eu esperava:** Mensagem de erro, porque não existe financiamento de valor negativo.
- **O que aconteceu:** Colando com o mouse, o valor negativo entrou. O site calculou prestação de -338,70 e total de -1.354,80, com -64,80 de juros. Ele tenta bloquear o sinal de menos, mas deixa passar pelo Colar do mouse.
- **Evidência:** [BUG-02.png](evidencias/BUG-02.png) e [vídeo do CEN02, parte 1](https://www.loom.com/share/8d42fec941db4ab6a903fb551da0891b): minuto 2:34 (campo vazio depois das tentativas pelo teclado), 2:59 (-1290 colado no campo) e 3:15 (resultado negativo)

### BUG-03: Juros negativos quando o total pago é menor que a dívida

- **Severidade:** Média
- **Origem:** CEN02, linha 3
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 10 meses, prestação 50,00 e valor financiado 1.000,00. 3) Cliquei em Calcular.
- **O que eu esperava:** Mensagem avisando que as prestações não pagam o valor financiado.
- **O que aconteceu:** Taxa de -10,956030% e o texto "sendo -500,00 de juros".
- **Evidência:** [BUG-03.png](evidencias/BUG-03.png) e [vídeo do CEN02, parte 2](https://www.loom.com/share/c71ff38d57694028adb89f9927c80ea6), minuto 0:45

### BUG-04: Número de meses quebrado é aceito

- **Severidade:** Baixa
- **Origem:** CEN02, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 2,5 meses, taxa 1,99 e valor financiado 1.290,00. 3) Cliquei em Calcular.
- **O que eu esperava:** Mensagem pedindo um número inteiro de meses, porque a prestação é mensal.
- **O que aconteceu:** Calcula prestação de 534,06 para "2,50 parcelas".
- **Evidência:** [BUG-04.png](evidencias/BUG-04.png) e [vídeo do CEN02, parte 1](https://www.loom.com/share/8d42fec941db4ab6a903fb551da0891b), minuto 4:14

### BUG-05: Taxa de 0% é tratada como campo vazio

- **Severidade:** Média
- **Origem:** CEN03, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 10 meses, taxa 0 e valor financiado 1.000,00. 3) Cliquei em Calcular.
- **O que eu esperava:** Prestação de 100,00, porque 1000 em 10 vezes sem juros dá 100. Ou uma mensagem dizendo que não aceita taxa zero.
- **O que aconteceu:** O site mostrou a mensagem "Informe 3 valores e pressione o botão 'Calcular' para obter o 4º", mas eu tinha informado os 3. Na tela, o campo da taxa ficou 0,000000 e o campo da prestação ficou 0,00 (minuto 3:56).
- **Evidência:** [BUG-05.png](evidencias/BUG-05.png) e [vídeo do CEN03](https://www.loom.com/share/96345c34c4294a29a6e25be8690fa71e), minuto 3:56

### BUG-06: Diferença de 1 centavo no valor financiado

- **Severidade:** Baixa
- **Origem:** CT01, linha 4
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 24 meses, taxa 1,99 e prestação 935,00. 3) Cliquei em Calcular.
- **O que eu esperava:** 17.704,57. No Excel, a conta é =VP(1,99%;24;-935).
- **O que aconteceu:** 17.704,56. Os juros também mudaram 1 centavo: 4.735,44 em vez de 4.735,43.
- **Evidência:** [BUG-06-excel.png](evidencias/BUG-06-excel.png) e [vídeo da linha 4 do CT01](https://www.loom.com/share/0761aa7e23f049638fde940a17101c91), minuto 0:44

### BUG-09: Valor digitado sem centavos (935) vira 9,35

- **Severidade:** Média
- **Origem:** CT01, linha 4, primeira tentativa (encontrei durante a execução do caso de teste)
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 24 meses e taxa 1,99. 3) No valor da prestação, digitei 935, igual ao exemplo que aparece na própria tela do site ("Valor da prestação = 935"). 4) Cliquei em Calcular.
- **O que eu esperava:** Que o campo ficasse com 935,00, como no exemplo do site.
- **O que aconteceu:** O campo mostrou 9,35, porque ele tem máscara de moeda: os dois últimos números viram centavos. Ao clicar em Calcular, o site usou 9,35 e mostrou valor financiado de 177,05, em vez de 17.704,57, sem nenhum aviso. Quem segue o exemplo do site, sem digitar os centavos, informa um valor 100 vezes menor. Depois refiz a linha com 935,00.
- **Evidência:** [vídeo do CT01](https://www.loom.com/share/2bf1b54d56cb41b3a58fe6aa0cc008c9), minutos 3:26 (9,35 no campo da prestação) e 3:31 (valor financiado de 177,05)

### BUG-10: Botão Limpar não apaga a mensagem de erro

- **Severidade:** Baixa
- **Origem:** CEN01, linha 3 (encontrei enquanto executava o cenário)
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei os 4 valores: 4 meses, taxa 1,99, prestação 999,00 e valor financiado 1.290,00. 3) Cliquei em Calcular e apareceu a mensagem de erro. 4) Cliquei em Limpar.
- **O que eu esperava:** Que os campos ficassem vazios e a mensagem vermelha sumisse.
- **O que aconteceu:** Os campos ficaram vazios, mas a mensagem "Informe 3 valores e pressione o botão 'Calcular' para obter o 4º" continuou na tela.
- **Evidência:** [BUG-10.png](evidencias/BUG-10.png) e [vídeo do CEN01](https://www.loom.com/share/a533c884326a4daaabbf24bd19b67e0a), minuto 2:31

## Testes exploratórios (1.7)

| ID | O que investiguei | Tela | Resultado |
|---|---|---|---|
| EXP-01 | Ponto e vírgula no valor financiado, digitando e colando | Financiamento com prestações fixas | BUG-07 |
| EXP-02 | Frase do resultado e botão Limpar depois de um cálculo certo | Financiamento com prestações fixas | BUG-08 |
| EXP-03 | Datas: período válido, datas invertidas, mês 13 e período no futuro | Correção de valores (IGP-M) | Sem defeito. Sugestão de melhoria |
| EXP-04 | Uso em tela de celular (iPhone SE, simulado no Chrome) | Financiamento com prestações fixas | BUG-11 |
| EXP-05 | Botões Imprimir e Voltar | Financiamento com prestações fixas | Sem defeito |

### BUG-07: Valor colado com ponto decimal (1290.50) vira 129.050,00

- **Severidade:** Alta
- **Origem:** EXP-01
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses e taxa 1,99. 3) No valor financiado, digitei 1290.50 pelo teclado: a máscara de moeda ignorou o ponto e o valor ficou 1.290,50, que é o certo. 4) Limpei, colei 1290.50 com o botão direito do mouse → Colar e cliquei em Calcular.
- **O que eu esperava:** Que o site usasse 1.290,50 ou avisasse que o formato estava errado.
- **O que aconteceu:** Colando, o valor financiado virou 129.050,00 e a prestação, 33.883,40, sem aviso. Pelo teclado a máscara protege o campo, mas pelo Colar do mouse não, igual ao BUG-02.
- **Evidência:** [BUG-07.png](evidencias/BUG-07.png) e [vídeo do EXP-01 e EXP-02](https://www.loom.com/share/aa01f537208641cbb1ffd266c66597fc), minuto 2:32

### BUG-08: Número de parcelas aparece com casas decimais

- **Severidade:** Baixa
- **Origem:** EXP-02
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) Informei 4 meses, taxa 1,99 e valor financiado 1.290,00. 3) Cliquei em Calcular e li a frase do resultado.
- **O que eu esperava:** "O total desse financiamento de 4 parcelas...".
- **O que aconteceu:** "O total desse financiamento de 4,00 parcelas...".
- **Evidência:** [BUG-08.png](evidencias/BUG-08.png) e [vídeo do EXP-01 e EXP-02](https://www.loom.com/share/aa01f537208641cbb1ffd266c66597fc), minuto 4:04. O mesmo texto aparece no [vídeo do EXP-04](https://www.loom.com/share/99fb2751dd4043ebb63ed5689daddc24), minuto 2:52

### BUG-11: A página não se adapta à tela do celular

- **Severidade:** Média
- **Origem:** EXP-04 (risco R7)
- **O que fiz:** 1) Abri Financiamento com prestações fixas. 2) No Chrome, abri a simulação de celular (F12 e Ctrl + Shift + M), escolhi iPhone SE (375 x 667) e zoom de 100%. 3) Informei 4 meses, taxa 1,99 e valor financiado 1.290,00. 4) Cliquei em Calcular.
- **O que eu esperava:** Uma página adaptada ao celular, com letras legíveis e campos fáceis de tocar.
- **O que aconteceu:** A página mostra o layout do computador encolhido. Letras, campos e botões ficam muito pequenos, e precisei aumentar o zoom para 150% para conseguir usar. O cálculo funciona e dá 338,70, mas a tela é difícil de usar.
- **Evidência:** [vídeo do EXP-04](https://www.loom.com/share/99fb2751dd4043ebb63ed5689daddc24), minuto 1:43 (layout do computador encolhido na tela estreita) e minuto 2:52 (cálculo com prestação de 338,70)

### EXP-03: Datas na Correção de valores (sem defeito)

Usei o índice IGP-M (FGV) só para conseguir executar o cálculo. O foco foi a validação das datas.

| Teste | Dados | Resultado |
|---|---|---|
| Período válido | 01/2024 a 12/2024, R$ 1.000,00 | Corrigiu para R$ 1.065,38. Passou |
| Datas invertidas | 12/2024 a 01/2024 | "Data final deve ser maior ou igual à data inicial". Passou |
| Mês que não existe | 13/2024 a 12/2030 | "Data inicial é uma data inválida". Passou |
| Período no futuro | 01/2024 a 12/2030 | "Valor do índice não disponível para o período solicitado". Passou |

**Evidência:** [vídeo do EXP-03](https://www.loom.com/share/3a6f95f394914bb082a7abd5cff9723b)

### EXP-05: Botões Imprimir e Voltar (sem defeito)

Fiz o cálculo de 4 meses, taxa 1,99 e valor financiado 1.290,00 (prestação de 338,70). O botão Imprimir abriu a pré-visualização em 1 folha, com 4 meses, taxa 1,990000%, prestação 338,70, valor financiado 1.290,00 e a frase do resultado (total de 1.354,80 reais, sendo 64,80 de juros). A frase sai com "4,00 parcelas", o mesmo texto do BUG-08. O botão Voltar levou para a página inicial da Calculadora do Cidadão, onde ficam as calculadoras.

**Evidência:** [vídeo do EXP-05](https://www.loom.com/share/82aaf82fb16d461e908e81b05b85d4ca) e [print da pré-visualização da impressão](evidencias/EXP-05-imprimir.png)

## Sugestão de melhoria

**Correção de valores sem botão Limpar.** A tela tem só os botões Corrigir valor e Voltar, e o Voltar leva para a página inicial, e não para o formulário vazio. Para recomeçar, descobri que dá para usar o menu Calculadora do cidadão → Correção de valores. Funciona, mas não é óbvio para o usuário. Não é um defeito, mas um botão Limpar, como existe no Financiamento, deixaria a tela mais fácil de usar.

## Resumo

| Severidade | Defeitos |
|---|---|
| Alta | BUG-01, BUG-07 |
| Média | BUG-02, BUG-03, BUG-05, BUG-09, BUG-11 |
| Baixa | BUG-04, BUG-06, BUG-08, BUG-10 |

Total: 11 defeitos e 1 sugestão de melhoria. Os mais graves são os de leitura de números (BUG-01, BUG-07 e BUG-09): o site calcula com um valor diferente do que a pessoa quis informar e não avisa nada.
