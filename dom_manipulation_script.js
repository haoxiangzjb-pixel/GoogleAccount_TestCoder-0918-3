// Script para manipular o DOM e salvar em um arquivo com nome aleatório

function manipulateDOMAndSave() {
    // Seleciona um elemento do DOM (por exemplo, um elemento com id 'target')
    const targetElement = document.getElementById('target');
    
    if (targetElement) {
        // Altera o texto do elemento
        const newText = 'Texto alterado pelo script!';
        targetElement.textContent = newText;
        
        // Gera um nome de arquivo aleatório
        const randomFileName = `output_${Math.floor(Math.random() * 1000000)}.txt`;
        
        // Cria o conteúdo a ser salvo
        const content = `Elemento alterado: ${newText}\nData: ${new Date().toISOString()}\nNome do arquivo: ${randomFileName}`;
        
        // Cria um Blob com o conteúdo
        const blob = new Blob([content], { type: 'text/plain' });
        
        // Cria um link para download
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = randomFileName;
        
        // Simula o clique para baixar o arquivo
        document.body.appendChild(a);
        a.click();
        
        // Remove o link após o download
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
        
        console.log(`Texto alterado para: ${newText}`);
        console.log(`Arquivo salvo como: ${randomFileName}`);
    } else {
        console.error('Elemento com id "target" não encontrado no DOM.');
    }
}

// Função para uso em ambiente Node.js (simulando manipulação DOM e salvando arquivo)
function manipulateAndSaveInNode() {
    // Como não temos DOM real em Node.js, criamos um exemplo simulado
    const jsdom = require('jsdom');
    const { JSDOM } = jsdom;
    
    // Criar um DOM virtual
    const dom = new JSDOM('<!DOCTYPE html><html><body><div id="target">Texto original</div></body></html>');
    const document = dom.window.document;
    
    // Manipular o DOM
    const targetElement = document.getElementById('target');
    if (targetElement) {
        const newText = 'Texto alterado pelo script!';
        targetElement.textContent = newText;
        
        // Gera um nome de arquivo aleatório
        const randomFileName = `output_${Math.floor(Math.random() * 1000000)}.txt`;
        
        // Cria o conteúdo a ser salvo
        const content = `Elemento alterado: ${newText}\nData: ${new Date().toISOString()}\nNome do arquivo: ${randomFileName}`;
        
        // Salva o conteúdo em um arquivo
        const fs = require('fs');
        fs.writeFileSync(randomFileName, content);
        
        console.log(`Texto alterado para: ${newText}`);
        console.log(`Arquivo salvo como: ${randomFileName}`);
    }
}

// Detecta se estamos no navegador ou no Node.js
if (typeof window !== 'undefined') {
    // No navegador
    // Adiciona um listener para quando o DOM estiver carregado
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', manipulateDOMAndSave);
    } else {
        manipulateDOMAndSave();
    }
} else {
    // No Node.js
    // Verifica se o módulo jsdom está disponível
    try {
        manipulateAndSaveInNode();
    } catch (error) {
        console.log('Ambiente Node.js detectado, mas jsdom não está instalado. Instale com: npm install jsdom');
        console.log('Executando versão simplificada para Node.js...');
        
        // Versão simplificada para Node.js sem jsdom
        const fs = require('fs');
        
        // Gera um nome de arquivo aleatório
        const randomFileName = `output_${Math.floor(Math.random() * 1000000)}.txt`;
        
        // Cria o conteúdo a ser salvo
        const content = `Simulando manipulação de DOM\nTexto alterado: Texto alterado pelo script!\nData: ${new Date().toISOString()}\nNome do arquivo: ${randomFileName}`;
        
        // Salva o conteúdo em um arquivo
        fs.writeFileSync(randomFileName, content);
        
        console.log(`Arquivo salvo como: ${randomFileName}`);
    }
}