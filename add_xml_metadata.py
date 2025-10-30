import xml.etree.ElementTree as ET
import random
import string
import os

def add_metadata_attributes(xml_content):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_content)
    
    # Função para gerar valores aleatórios para os metadados
    def random_string(length=10):
        return ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    
    # Adiciona atributos de metadados a cada elemento
    for element in root.iter():
        # Adiciona alguns atributos de metadados úteis
        element.set('id', f"id_{random_string(8)}")
        element.set('created_at', f"2023-{random.randint(1,12):02d}-{random.randint(1,28):02d}")
        element.set('version', f"{random.randint(1,3)}.{random.randint(0,9)}.{random.randint(0,9)}")
        element.set('source', f"app_{random_string(5)}")
        
        # Adiciona atributo de metadado adicional se não existir
        if 'description' not in element.attrib:
            element.set('description', f"Element {element.tag} metadata")
    
    return root

def save_xml_with_random_name(root_element, directory="./"):
    """
    Salva o elemento XML em um arquivo com nome aleatório
    """
    # Gera um nome de arquivo aleatório
    random_filename = f"metadata_{random_string(12)}.xml"
    filepath = os.path.join(directory, random_filename)
    
    # Escreve o XML no arquivo
    tree = ET.ElementTree(root_element)
    tree.write(filepath, encoding='utf-8', xml_declaration=True)
    
    print(f"XML salvo em: {filepath}")
    return filepath

def random_string(length=10):
    """Função auxiliar para gerar strings aleatórias"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=length))

if __name__ == "__main__":
    # Exemplo de conteúdo XML
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>John Doe</name>
        <age>30</age>
        <email>john@example.com</email>
    </person>
    <person>
        <name>Jane Smith</name>
        <age>25</age>
        <email>jane@example.com</email>
    </person>
</root>"""
    
    print("XML original:")
    print(sample_xml)
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    print("\nXML modificado com atributos de metadados:")
    # Converte de volta para string para exibir
    modified_xml_string = ET.tostring(modified_root, encoding='unicode')
    print(modified_xml_string)
    
    # Salva em arquivo com nome aleatório
    save_xml_with_random_name(modified_root, "/workspace/")