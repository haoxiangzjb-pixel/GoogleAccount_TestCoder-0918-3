-- Tabela Lua com métodos usando metatables

-- Cria a "classe" Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local self = setmetatable({}, Pessoa)
    self.nome = nome
    self.idade = idade
    return self
end

-- Método para saudar
function Pessoa:saudar()
    return "Olá, meu nome é " .. self.nome
end

-- Método para fazer aniversário
function Pessoa:fazerAniversario()
    self.idade = self.idade + 1
    return self.nome .. " agora tem " .. self.idade .. " anos"
end

-- Método para exibir informações
function Pessoa:exibirInfo()
    return "Nome: " .. self.nome .. ", Idade: " .. self.idade
end

-- Exemplo de uso
local p1 = Pessoa:novo("Alice", 25)
local p2 = Pessoa:novo("Bob", 30)

print(p1:saudar())
print(p1:exibirInfo())
print(p1:fazerAniversario())
print(p1:exibirInfo())

print("\n" .. p2:saudar())
print(p2:exibirInfo())
