class Product {
  // Fields
  final String id;
  final String name;
  final double price;
  final int stock;

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  // Method
  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  // Override toString()
  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  // Getters
  bool get isInStock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);
} // end of class Product

class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String toString() => 'ส่งฟรีทุกกรณี';
} // end of class Book

// Run | debug
void main() {
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32900, stock: 5);

  final book = Book(
    id: 'B1',
    name: 'Harry Poteto',
    price: 499,
    stock: 3,
    author: 'JK Rolling',
  );

  print(mouse.name);
  print(laptop.name);
  print(laptop.id);

  print(mouse);
  print(laptop.shippingLabel());

  print(mouse.isInStock);
  print(laptop.priceWithVat);

  print(book.isInStock);

  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} -> ${item.shippingLabel()}');
  }
}
