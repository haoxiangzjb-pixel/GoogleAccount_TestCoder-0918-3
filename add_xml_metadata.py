import xml.etree.ElementTree as ET
import random
import string
from datetime import datetime


def add_metadata_attributes(xml_string):
    """
    Adiciona atributos de metadados a elementos XML
    """
    # Parse do XML
    root = ET.fromstring(xml_string)
    
    # Adiciona atributos de metadados a todos os elementos
    for element in root.iter():
        # Adiciona um ID único
        element.set('id', ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)))
        # Adiciona timestamp
        element.set('timestamp', datetime.now().isoformat())
        # Adiciona versão do metadado
        element.set('metadata_version', '1.0')
        
    return root


def save_xml_with_random_name(root_element, prefix="metadata_xml_"):
    """
    Salva o elemento XML em um arquivo com nome aleatório
    """
    random_name = prefix + ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + ".xml"
    tree = ET.ElementTree(root_element)
    tree.write(random_name, encoding='utf-8', xml_declaration=True)
    return random_name


# Exemplo de uso
if __name__ == "__main__":
    # XML de exemplo
    sample_xml = """<?xml version="1.0" encoding="UTF-8"?>
<root>
    <person>
        <name>John Doe</name>
        <age>30</age>
        <city>New York</city>
    </person>
    <person>
        <name>Jane Smith</name>
        <age>25</age>
        <city>Los Angeles</city>
    </person>
</root>"""
    
    # Adiciona atributos de metadados
    modified_root = add_metadata_attributes(sample_xml)
    
    # Salva em arquivo com nome aleatório
    filename = save_xml_with_random_name(modified_root)
    
    print(f"XML modificado salvo em: {filename}")
    
    # Mostra o XML resultante
    ET.dump(modified_root)