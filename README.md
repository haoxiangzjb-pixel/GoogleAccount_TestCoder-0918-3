# Script de Manipulação de DOM

Este projeto contém um script JavaScript que demonstra como manipular o DOM para alterar o texto de um elemento e salvar o resultado em um arquivo com nome aleatório.

## Arquivos

- `dom_manipulation_script.js`: Script principal que pode ser executado tanto no navegador quanto no Node.js
- `example.html`: Exemplo de página HTML que demonstra o uso do script no navegador
- `output_*.txt`: Arquivos gerados pelo script com nomes aleatórios

## Funcionalidades

1. Seleciona um elemento do DOM com ID "target"
2. Altera o texto desse elemento
3. Gera um nome de arquivo aleatório
4. Cria um arquivo de texto com informações sobre a alteração
5. No navegador: faz o download automático do arquivo
6. No Node.js: salva o arquivo localmente

## Como usar

### No navegador:
1. Abra o arquivo `example.html` em um navegador
2. Clique no botão "Alterar Texto e Salvar"
3. O texto será alterado e um arquivo será baixado automaticamente

### No Node.js:
1. Execute o script com o comando:
   ```
   node dom_manipulation_script.js
   ```
2. Um arquivo com nome aleatório será criado no diretório

## Observações

- No ambiente Node.js, é possível instalar o pacote `jsdom` para simular completamente o ambiente do navegador:
  ```
  npm install jsdom
  ```
- O script detecta automaticamente se está sendo executado no navegador ou no Node.js e se adapta de acordo