import 'package:flutter/material.dart';

// Clase Product
class Product {
  String name;
  double price;

  Product({required this.name, required this.price});
}

// Clase ShoppingCart
class ShoppingCart {
  final List<Product> _products = [];

  List<Product> get products => _products;

  void addProduct(Product product) {
    _products.add(product);
  }

  double subtotal() {
    return _products.fold(0, (sum, item) => sum + item.price);
  }

  double applyDiscount(double discountPercentage) {
    return subtotal() * ((100 - discountPercentage) / 100);
  }

  double totalWithTax(double taxPercentage) {
    return applyDiscount(0) * (1 + taxPercentage / 100);
  }
}

// Widget principal
class EjercicioDart5 extends StatefulWidget {
  const EjercicioDart5({super.key});

  @override
  State<EjercicioDart5> createState() => _EjercicioDart5State();
}

class _EjercicioDart5State extends State<EjercicioDart5> {
  final ShoppingCart cart = ShoppingCart();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  double discount = 0;
  double tax = 0;

  void _addProduct() {
    final name = nameController.text;
    final price = double.tryParse(priceController.text) ?? 0;

    if (name.isEmpty || price <= 0) return;

    setState(() {
      cart.addProduct(Product(name: name, price: price));
    });

    nameController.clear();
    priceController.clear();
  }

  double _calculateTotal() {
    double total = cart.subtotal();
    total = total * ((100 - discount) / 100); // aplica descuento
    total = total * (1 + tax / 100); // aplica impuesto
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito de Compras'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Formulario de producto
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre del producto',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text('Agregar Producto'),
            ),
            const SizedBox(height: 20),
            // Lista de productos
            const Text(
              'Productos en el carrito:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cart.products.length,
                itemBuilder: (_, index) {
                  final product = cart.products[index];
                  return ListTile(
                    title: Text(product.name),
                    trailing: Text('\$${product.price.toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
            const Divider(),
            // Descuento e impuesto
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Descuento (%)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  discount = double.tryParse(value) ?? 0;
                });
              },
            ),
            const SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Impuesto (%)',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  tax = double.tryParse(value) ?? 0;
                });
              },
            ),
            const SizedBox(height: 10),
            Text(
              'Total: \$${_calculateTotal().toStringAsFixed(2)}',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
