# Exemplos de Código com Destaque de Sintaxe

## Exemplo em Python

```python
def fibonacci(n):
    """
    Gera os primeiros n números da sequência de Fibonacci
    """
    if n <= 0:
        return []
    elif n == 1:
        return [0]
    elif n == 2:
        return [0, 1]
    
    sequence = [0, 1]
    for i in range(2, n):
        next_num = sequence[i-1] + sequence[i-2]
        sequence.append(next_num)
    
    return sequence

# Exemplo de uso
print(fibonacci(10))
```

## Exemplo em JavaScript

```javascript
class Calculator {
    constructor() {
        this.result = 0;
    }
    
    add(num) {
        this.result += num;
        return this;
    }
    
    subtract(num) {
        this.result -= num;
        return this;
    }
    
    multiply(num) {
        this.result *= num;
        return this;
    }
    
    divide(num) {
        if (num === 0) {
            throw new Error("Divisão por zero não é permitida");
        }
        this.result /= num;
        return this;
    }
    
    getResult() {
        return this.result;
    }
}

// Exemplo de uso
const calc = new Calculator();
console.log(calc.add(10).multiply(2).subtract(5).getResult()); // Resultado: 15
```

## Exemplo em Java

```java
import java.util.ArrayList;
import java.util.List;

public class PrimeChecker {
    
    public static boolean isPrime(int number) {
        if (number <= 1) {
            return false;
        }
        if (number <= 3) {
            return true;
        }
        if (number % 2 == 0 || number % 3 == 0) {
            return false;
        }
        
        for (int i = 5; i * i <= number; i += 6) {
            if (number % i == 0 || number % (i + 2) == 0) {
                return false;
            }
        }
        return true;
    }
    
    public static List<Integer> getPrimesUpTo(int limit) {
        List<Integer> primes = new ArrayList<>();
        for (int i = 2; i <= limit; i++) {
            if (isPrime(i)) {
                primes.add(i);
            }
        }
        return primes;
    }
    
    public static void main(String[] args) {
        System.out.println("Números primos até 30: " + getPrimesUpTo(30));
    }
}
```

## Exemplo em C++

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

class NumberProcessor {
private:
    std::vector<int> numbers;
    
public:
    void addNumber(int num) {
        numbers.push_back(num);
    }
    
    int getMax() {
        if (numbers.empty()) {
            throw std::runtime_error("Lista vazia");
        }
        return *std::max_element(numbers.begin(), numbers.end());
    }
    
    int getMin() {
        if (numbers.empty()) {
            throw std::runtime_error("Lista vazia");
        }
        return *std::min_element(numbers.begin(), numbers.end());
    }
    
    double getAverage() {
        if (numbers.empty()) {
            return 0.0;
        }
        long long sum = 0;
        for (int num : numbers) {
            sum += num;
        }
        return static_cast<double>(sum) / numbers.size();
    }
};

int main() {
    NumberProcessor processor;
    processor.addNumber(10);
    processor.addNumber(5);
    processor.addNumber(8);
    processor.addNumber(20);
    processor.addNumber(3);
    
    std::cout << "Máximo: " << processor.getMax() << std::endl;
    std::cout << "Mínimo: " << processor.getMin() << std::endl;
    std::cout << "Média: " << processor.getAverage() << std::endl;
    
    return 0;
}
```