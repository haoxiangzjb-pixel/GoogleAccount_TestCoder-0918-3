// Script para manipular o DOM e salvar em arquivo com nome aleatório

// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    // Gerar uma string aleatória de 10 caracteres
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return `${result}.${extension}`;
}

// Função para manipular o DOM e alterar o texto de um elemento
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    
    if (element) {
        // Armazenar o texto original antes de alterar
        const originalText = element.textContent || element.innerText;
        
        // Alterar o texto do elemento
        element.textContent = newText;
        
        console.log(`Texto do elemento '${elementId}' alterado de "${originalText}" para "${newText}"`);
        
        return originalText;
    } else {
        console.error(`Elemento com ID '${elementId}' não encontrado!`);
        return null;
    }
}

// Função para salvar texto em arquivo com nome aleatório
function saveToFile(content, extension = 'txt') {
    const fileName = generateRandomFileName(extension);
    
    // Criar um Blob com o conteúdo
    const blob = new Blob([content], { type: 'text/plain' });
    
    // Criar um link temporário para download
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = fileName;
    
    // Simular o clique para download
    document.body.appendChild(a);
    a.click();
    
    // Limpar após o download
    setTimeout(() => {
        document.body.removeChild(a);
        window.URL.revokeObjectURL(url);
    }, 100);
    
    console.log(`Arquivo salvo como: ${fileName}`);
    return fileName;
}

// Função principal que combina as operações
function manipulateDOMAndSave(elementId, newText, fileExtension = 'txt') {
    // Primeiro, alteramos o texto do elemento
    const originalText = changeElementText(elementId, newText);
    
    if (originalText !== null) {
        // Depois, criamos o conteúdo do arquivo com informações sobre a alteração
        const fileContent = `Alteração de DOM realizada em: ${new Date().toISOString()}\n\n`;
        fileContent += `Elemento: ${elementId}\n`;
        fileContent += `Texto original: ${originalText}\n`;
        fileContent += `Novo texto: ${newText}\n\n`;
        fileContent += `Este arquivo foi gerado automaticamente pelo script de manipulação de DOM.`;
        
        // Salvamos o conteúdo em um arquivo com nome aleatório
        const fileName = saveToFile(fileContent, fileExtension);
        
        return {
            fileName: fileName,
            originalText: originalText,
            newText: newText
        };
    }
    
    return null;
}

// Exemplo de uso (descomente as linhas abaixo para testar em um ambiente com DOM):
/*
// Criar um elemento de exemplo para demonstração
const exampleElement = document.createElement('div');
exampleElement.id = 'example-text';
exampleElement.textContent = 'Texto original';
document.body.appendChild(exampleElement);

// Executar a função de manipulação e salvamento
manipulateDOMAndSave('example-text', 'Novo texto alterado pelo script!', 'txt');
*/

// Exportar funções para uso em outros módulos (se estiver em ambiente Node.js)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        generateRandomFileName,
        changeElementText,
        saveToFile,
        manipulateDOMAndSave
    };
}