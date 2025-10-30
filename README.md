# Exemplo de Uso de Array em VBA para Armazenar Dados de Planilha

Este projeto contém um exemplo de código VBA que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um novo arquivo Excel com nome aleatório

## Arquivos

- `planilha_array.vba`: Contém o código VBA com as funções necessárias
- `dados_exemplo.csv`: Arquivo de exemplo com dados para testar a funcionalidade

## Como usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor do VBA
2. Insira um novo módulo (`Inserir > Módulo`)
3. Cole o código contido em `planilha_array.vba`
4. Execute a sub-rotina `ExemploPreenchimentoDados` para preencher células de exemplo
5. Execute a sub-rotina `ArmazenarDadosEmArrayESalvar` para armazenar os dados em um array e salvá-los em um novo arquivo com nome aleatório

## Funcionalidades

- Leitura de dados de uma planilha para um array bidimensional
- Geração de nome de arquivo aleatório baseado na data/hora e número aleatório
- Criação de novo arquivo Excel com os dados armazenados no array
- Mensagem de confirmação após o salvamento

O nome do arquivo gerado seguirá o padrão: `Dados_YYYYMMDD_HHMMSS_numeroaleatorio.xlsx`