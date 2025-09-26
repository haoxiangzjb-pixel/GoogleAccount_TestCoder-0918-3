// Определение интерфейса Product
interface Product {
  id: number;
  название: string; // Используем кириллическое поле как в задании
  цена: number; // Используем кириллическое поле как в задании
}

// Пример использования
const exampleProduct: Product = {
  id: 1,
  название: "Пример товара",
  цена: 99.99
};

console.log(exampleProduct);