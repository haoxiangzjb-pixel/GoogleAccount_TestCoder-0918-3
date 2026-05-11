-- Tabela com métodos usando metatables em Lua

-- Define a classe Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local instancia = setmetatable({}, Pessoa)
    instancia.nome = nome
    instancia.idade = idade
    return instancia
end

-- Método para saudar
function Pessoa:saudar()
    print("Olá, meu nome é " .. self.nome)
end

-- Método para fazer aniversário
function Pessoa:fazerAniversario()
    self.idade = self.idade + 1
    print(self.nome .. " fez " .. self.idade .. " anos!")
end

-- Método para exibir informações
function Pessoa:exibirInfo()
    print("Nome: " .. self.nome .. ", Idade: " .. self.idade)
end

-- Exemplo de uso
local pessoa1 = Pessoa:novo("João", 25)
local pessoa2 = Pessoa:novo("Maria", 30)

pessoa1:saudar()
pessoa1:fazerAniversario()
pessoa1:exibirInfo()

print("---")

pessoa2:saudar()
pessoa2:exibirInfo()
