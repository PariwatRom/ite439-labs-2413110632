// L02/practice/01_product.dart — พิมพ์ตามสไลด์ 11, 14, 16, 18
// class · constructor · method · getter · extends
// รัน: dart run L02\practice\01_product.dart

class Product {
  final String id; // field
  final String name;
  final double price;
  final int stock;

  Product({ //Constructor
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0, // ค่าเริ่มต้น ไม่ใส่ = 0
  });

  bool get isInStock => stock > 0; // getter: เรียกโดยไม่ใส่ ()

  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

  String shippingLabel() { // method: เรียกโดยใส่ ()
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  @override // เขียนทับของเดิม
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
} //end of class Product

class Book extends Product { // สืบทอด: Book เป็น Product ชนิดหนึ่ง
  final String author;
  Book({required super.id, required super.name,
      required super.price, super.stock,
      required this.author});
  @override
  String shippingLabel() => 'ส่งฟรีทุกกรณี';
}

void main() {
  // สไลด์ 11
  final mouse = Product(id: 'p1', name: 'Mouse', price: 590);
  final laptop = Product(id: 'p2', name: 'Laptop', price: 32900, stock: 5);
  print(mouse.name); // อ่าน field ด้วยเครื่องหมายจุด ( . )
  print(laptop.price);
  print(mouse.stock);

  // สไลด์ 14
  print(mouse); //เรียกใช้คำสั่ง mouse.toString()
  print(laptop.shippingLabel());

  // สไลด์ 16
  print(mouse.isInStock);
  print(laptop.priceWithVat);

  // สไลด์ 18
  final book = Book(id: 'b1', name: 'เรียน Flutter', price: 450, stock: 3,
      author: 'สมชาย');
  print(book.isInStock);
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} → ${item.shippingLabel()}');
  }
}
