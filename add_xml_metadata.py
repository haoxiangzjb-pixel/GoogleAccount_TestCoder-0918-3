#!/usr/bin/env python3
"""
Script para adicionar atributos de metadados a elementos XML
e salvar em um arquivo com nome aleatório.
"""

import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime


def generate_random_filename(length=8, extension=".xml"):
    """Gera um nome de arquivo aleatório."""
    chars = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(chars) for _ in range(length))
    return f"xml_metadata_{random_name}{extension}"


def add_metadata_attributes(xml_string, metadata=None):
    """
    Adiciona atributos de metadados aos elementos XML.
    
    Args:
        xml_string: String contendo o XML original
        metadata: Dicionário com metadados para adicionar (opcional)
    
    Returns:
        String com o XML modificado
    """
    # Metadados padrão se nenhum for fornecido
    if metadata is None:
        metadata = {
            "created_at": datetime.now().isoformat(),
            "version": "1.0",
            "author": "system",
            "processed": "true"
        }
    
    # Parse do XML
    root = ET.fromstring(xml_string)
    
    # Adiciona metadados ao elemento raiz
    for key, value in metadata.items():
        root.set(key, str(value))
    
    # Adiciona atributo 'id' único para cada elemento filho
    for elem in root.iter():
        if 'id' not in elem.attrib:
            elem.set('id', ''.join(random.choices(string.ascii_letters + string.digits, k=6)))
    
    # Converte de volta para string
    return ET.tostring(root, encoding='unicode')


def main():
    # XML de exemplo
    xml_example = """<?xml version="1.0" encoding="UTF-8"?>
<documento>
    <titulo>Exemplo de Documento</titulo>
    <conteudo>
        <paragrafo>Este é o primeiro parágrafo.</paragrafo>
        <paragrafo>Este é o segundo parágrafo.</paragrafo>
    </conteudo>
    <autor>João Silva</autor>
</documento>"""
    
    # Metadados personalizados
    metadata = {
        "created_at": datetime.now().isoformat(),
        "version": "2.0",
        "author": "metadata_processor",
        "category": "exemplo",
        "language": "pt-BR",
        "processed": "true"
    }
    
    # Processa o XML
    processed_xml = add_metadata_attributes(xml_example, metadata)
    
    # Gera nome aleatório para o arquivo
    filename = generate_random_filename()
    
    # Salva o arquivo
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(processed_xml)
    
    print(f"XML processado salvo em: {filename}")
    print("\nConteúdo do arquivo:")
    print("-" * 50)
    print(processed_xml)
    
    return filename


if __name__ == "__main__":
    main()
