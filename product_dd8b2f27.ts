import { randomUUID } from 'crypto';

export interface Product {
  id: string;
  name: string;
  price: number;
}

export class ProductImpl implements Product {
  public id: string;
  public name: string;
  public price: number;

  constructor(name: string, price: number) {
    this.id = randomUUID();
    this.name = name;
    this.price = price;
  }
}
