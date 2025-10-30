#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, int a) : marca(m), ano(a) {}

    // Método virtual para permitir polimorfismo
    virtual void exibirInfo() {
        std::cout << "Veículo - Marca: " << marca << ", Ano: " << ano << std::endl;
    }

    // Método para obter a marca
    std::string getMarca() const {
        return marca;
    }

    // Método virtual para ser sobrescrito
    virtual ~Veiculo() {
        std::cout << "Destrutor de Veiculo chamado" << std::endl;
    }
};

// Classe derivada
class Carro : public Veiculo {
private:
    int portas;

public:
    // Construtor da classe derivada
    Carro(std::string m, int a, int p) : Veiculo(m, a), portas(p) {}

    // Sobrescrita do método da classe base
    void exibirInfo() override {
        std::cout << "Carro - Marca: " << marca << ", Ano: " << ano << ", Portas: " << portas << std::endl;
    }

    // Método específico da classe derivada
    int getPortas() const {
        return portas;
    }

    // Destrutor da classe derivada
    ~Carro() {
        std::cout << "Destrutor de Carro chamado" << std::endl;
    }
};

int main() {
    // Criando objetos das classes
    Veiculo v1("Generico", 2020);
    Carro c1("Fiat", 2022, 4);

    // Chamando métodos das classes
    v1.exibirInfo();
    c1.exibirInfo();

    // Demonstrando acesso a método da classe base
    std::cout << "Marca do carro: " << c1.getMarca() << std::endl;
    std::cout << "Número de portas: " << c1.getPortas() << std::endl;

    return 0;
}