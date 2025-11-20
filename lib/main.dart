import 'package:flutter/material.dart';

void main() {
  runApp(MyShopMiniApp());
}

class MyShopMiniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      theme: ThemeData(visualDensity: VisualDensity.adaptivePlatformDensity),
      home: HomeScreen(),
    );
  }
}

// Data contoh kategori
final List<Category> categories = [
  Category('Makanan', Icons.fastfood),
  Category('Minuman', Icons.local_drink),
  Category('Elektronik', Icons.electrical_services),
];

// Data produk dalam kategori
final Map<String, List<Product>> productsByCategory = {
  'Makanan': [
    Product('Donat', Icons.cake, 5000),
    Product('Kue Lapis', Icons.cake, 12000),
  ],
  'Minuman': [
    Product('Es Teh', Icons.local_drink, 3000),
    Product('Kopi', Icons.local_cafe, 8000),
  ],
  'Elektronik': [
    Product('Headphone', Icons.headset, 150000),
    Product('Speaker', Icons.speaker, 250000),
  ],
};

class Category {
  final String name;
  final IconData icon;
  Category(this.name, this.icon);
}

class Product {
  final String name;
  final IconData icon;
  final int price;
  Product(this.name, this.icon, this.price);
}

// Halaman Home
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background gradient
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue.shade300, Colors.blue.shade900],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Kategori',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: categories.map((category) {
                  return Card(
                    color: Colors.white70,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductListScreen(category.name),
                          ),
                        );
                      },
                      child: Container(
                        width: 100,
                        height: 100,
                        padding: EdgeInsets.all(8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(category.icon, size: 40, color: Colors.blue),
                            SizedBox(height: 8),
                            Text(
                              category.name,
                              style: TextStyle(color: Colors.blueAccent),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman daftar produk dalam kategori
class ProductListScreen extends StatelessWidget {
  final String categoryName;
  ProductListScreen(this.categoryName);

  @override
  Widget build(BuildContext context) {
    final List<Product> products = productsByCategory[categoryName] ?? [];
    return Scaffold(
      body: Container(
        // Background gradient
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade200, Colors.deepOrange.shade700],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  categoryName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: EdgeInsets.all(8),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: products.map((product) {
                    return Card(
                      color: Colors.white70,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailScreen(product),
                            ),
                          );
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              product.icon,
                              size: 40,
                              color: Colors.deepOrange,
                            ),
                            SizedBox(height: 8),
                            Text(
                              product.name,
                              style: TextStyle(color: Colors.deepOrange),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Rp ${product.price}',
                              style: TextStyle(color: Colors.deepOrange),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman detail produk
class ProductDetailScreen extends StatelessWidget {
  final Product product;
  ProductDetailScreen(this.product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background gradient
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade300, Colors.green.shade900],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(product.icon, size: 100, color: Colors.white),
                SizedBox(height: 16),
                Text(
                  product.name,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Rp ${product.price}',
                  style: TextStyle(fontSize: 24, color: Colors.white70),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Kembali',
                    style: TextStyle(
                      color: Colors.green.shade900,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
