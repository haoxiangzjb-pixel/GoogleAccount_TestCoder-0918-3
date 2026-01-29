#!/usr/bin/env python3
"""
Gera um arquivo TOML com valores datetime para marcação de tempo de configuração.
O arquivo é salvo com um nome aleatório.
"""

import datetime
import random
import string
import tomli_w


def generate_random_filename(length: int = 16) -> str:
    """Gera um nome de arquivo aleatório com caracteres minúsculos e dígitos."""
    characters = string.ascii_lowercase + string.digits
    return ''.join(random.choices(characters, k=length)) + '.toml'


def create_config_with_datetime() -> dict:
    """
    Cria um dicionário de configuração com valores datetime.
    
    Inclui:
    - created_at: momento de criação da configuração
    - updated_at: momento de atualização
    - effective_from: data/hora de início de vigência
    - expires_at: data/hora de expiração
    - schedule: lista de tarefas com timestamps
    """
    now = datetime.datetime.now(datetime.timezone.utc)
    
    config = {
        "app_name": "Configuracao com Datetime",
        "version": "1.0.0",
        
        "timestamps": {
            "created_at": now,
            "updated_at": now,
            "last_sync": now,
        },
        
        "settings": {
            "effective_from": now + datetime.timedelta(minutes=5),
            "expires_at": now + datetime.timedelta(days=30),
            "timezone": "UTC",
        },
        
        "schedule": [
            {"name": "rotina_matinal", "scheduled_at": now.replace(hour=8, minute=0, second=0, microsecond=0)},
            {"name": "rotina_noturna", "scheduled_at": now.replace(hour=22, minute=0, second=0, microsecond=0)},
        ],
    }
    
    return config


def main():
    config = create_config_with_datetime()
    filename = generate_random_filename()
    
    # Serializa para TOML usando tomli_w
    toml_content = tomli_w.dumps(config)
    
    # Salva no arquivo
    with open(filename, 'wb') as f:
        f.write(toml_content.encode('utf-8'))
    
    print(f"Arquivo criado: {filename}")
    print("\nConteúdo:")
    print(toml_content)
    
    # Validação: ler de volta para confirmar que é válido TOML
    import tomllib
    with open(filename, 'rb') as f:
        loaded = tomllib.load(f)
    
    print(f"\nValidação: Configuração carregada com sucesso de '{filename}'")
    print(f"- app_name: {loaded['app_name']}")
    print(f"- created_at: {loaded['timestamps']['created_at']}")
    print(f"- expires_at: {loaded['settings']['expires_at']}")


if __name__ == "__main__":
    main()
