class Car {
  String brand;
  int year;

  Car(this.brand, this.year);
}

void main() {
  Car myCar = Car("Tesla", 2022);
  print('Car Brand: ${myCar.brand}, Year: ${myCar.year}');
}