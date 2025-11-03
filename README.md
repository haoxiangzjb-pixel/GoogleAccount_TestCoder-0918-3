# Armazenar Dados em Array VBA

Este projeto contém um código VBA que demonstra como:

1. Armazenar dados de uma planilha em um array
2. Salvar esses dados em um novo arquivo com nome aleatório

## Conteúdo

O arquivo `ArmazenarDadosArray.bas` contém duas sub-rotinas principais:

- `ArmazenarDadosEmArrayESalvar()`: Lê os dados da planilha ativa, armazena em um array e salva em um novo arquivo Excel com nome aleatório
- `ExemploPreenchimentoDados()`: Preenche a planilha com dados de exemplo para testar a funcionalidade

## Como usar

1. Abra o Excel e pressione `ALT + F11` para acessar o Editor VBA
2. Vá para `Inserir > Módulo`
3. Cole o conteúdo do arquivo `ArmazenarDadosArray.bas`
4. Execute a sub-rotina `ExemploPreenchimentoDados()` para preencher com dados de exemplo
5. Execute a sub-rotina `ArmazenarDadosEmArrayESalvar()` para armazenar os dados em array e salvar em um novo arquivo

O novo arquivo será salvo no mesmo diretório do workbook atual com um nome no formato: `Dados_ddmmyyyy_hhmmss_nnnn.xlsx`

## Funcionalidades

- Leitura automática de todas as linhas e colunas com dados
- Armazenamento em array bidimensional
- Geração de nome de arquivo aleatório baseado na data/hora e número aleatório
- Criação de novo arquivo Excel com os dados do array