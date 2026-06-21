import 'package:flutter/material.dart';

void main() => runApp(const FashionApp());
List<Product> myOrders = [];

class Product {
  final String name;
  final String price;
  final String imagePath;
  final String description;
  final List<Color> colors; // Add this

  Product({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.colors, // Update constructor
  });
}

class CategoryItem {
  final String name;
  final IconData icon;
  CategoryItem(this.name, this.icon);
}

// --- APP ROOT ---
class FashionApp extends StatelessWidget {
  const FashionApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blueGrey, useMaterial3: true),
      home: const MainScreen(),
    );
  }
}

// --- MAIN SCREEN (BOTTOM NAV) ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    const SearchPage(),         // New Search Page
    const NotificationsPage(),  // New Notifications Page
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// --- HOME PAGE ---
class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<CategoryItem> categories = [
    CategoryItem("Men", Icons.male),
    CategoryItem("Women", Icons.female),
    CategoryItem("Kids", Icons.child_care),
    CategoryItem("Accessories", Icons.watch),
    CategoryItem("Sale", Icons.local_offer),
  ];

  final Map<String, List<Product>> categorizedProducts = {
    "Men": [
      Product(
          name: "Linen Shirt",
          price: "\$49.99",
          imagePath: "assets/images/shirt1.jpg",
          description: "Breathable linen shirt.",
          colors: [Colors.blue, Colors.white, Colors.black]
      ),
      Product(
          name: "Chino Pants",
          price: "\$59.99",
          imagePath: "assets/images/pant1.jpg",
          description: "Classic fit chino pants.",
          colors: [Colors.brown, Colors.amber, Colors.grey]
      ),
    ],
    "Women": [
      Product(
          name: "Floral Dress",
          price: "\$39.99",
          imagePath: "assets/images/shirt2.jpg",
          description: "Summer floral dress.",
          colors: [Colors.pink, Colors.yellow, Colors.teal]
      ),
      Product(
          name: "Denim Jacket",
          price: "\$79.99",
          imagePath: "assets/images/jacket1.jpg",
          description: "Trendy denim jacket.",
          colors: [Colors.blueGrey, Colors.indigo]
      ),
    ],
    "Kids": [
      Product(
          name: "Kids Cotton Tee",
          price: "\$19.99",
          imagePath: "assets/images/kid.png",
          description: "Soft organic cotton t-shirt.",
          colors: [Colors.red, Colors.green, Colors.blue]
      ),
      Product(
          name: "Kids Jeans",
          price: "\$29.99",
          imagePath: "assets/images/kid_jeans.png",
          description: "Durable jeans for active play.",
          colors: [Colors.blue, Colors.black]
      ),
    ],
    "Accessories": [
      Product(
          name: "Leather Belt",
          price: "\$25.00",
          imagePath: "assets/images/img.png",
          description: "Genuine leather belt.",
          colors: [Colors.brown, Colors.black]
      ),
    ],
    "Sale": [
      Product(
          name: "Clearance Hoodie",
          price: "\$15.00",
          imagePath: "assets/images/hoodie.png",
          description: "Limited stock clearance.",
          colors: [Colors.grey, Colors.orange]
      ),
    ],
  };

  final List<String> posters = const [
    "assets/images/dualipa.jpg",
    "assets/images/srk.png",
    "assets/images/ana.jpg",

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CircleAvatar(backgroundImage: AssetImage("assets/images/logo_ui.jpg"),),
        backgroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.shopping_bag_outlined), onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPosterCarousel(),
          const SizedBox(height: 20),
          _buildSectionHeader("Categories", () {}),
          _buildCategories(context),
          const SizedBox(height: 20),
          _buildSectionHeader("Suggested for You", () {}),
          _buildSuggestedClothes(context),
        ],
      ),
    );
  }

  Widget _buildPosterCarousel() => SizedBox(
    height: 180,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: posters.length,
      itemBuilder: (ctx, i) => Container(
        width: 300,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(image: AssetImage(posters[i]), fit: BoxFit.cover),
        ),
      ),
    ),
  );

  Widget _buildSectionHeader(String title, VoidCallback onTap) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      TextButton(onPressed: onTap, child: const Text("See All")),
    ],
  );

  Widget _buildCategories(BuildContext context) => SizedBox(
    height: 110,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (ctx, i) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: GestureDetector(
          onTap: () {
            final categoryName = categories[i].name;
            final items = categorizedProducts[categoryName] ?? [];
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CategoryPage(category: categoryName, products: items)),
            );
          },
          child: Column(
            children: [
              CircleAvatar(radius: 30, backgroundColor: Colors.blueGrey[100], child: Icon(categories[i].icon, color: Colors.blueGrey)),
              const SizedBox(height: 8),
              Text(categories[i].name),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _buildSuggestedClothes(BuildContext context) {
    final allProducts = categorizedProducts.values.expand((list) => list).toList();
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allProducts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.70),
      itemBuilder: (ctx, i) => GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetail(product: allProducts[i]))),
        child: Card(
          child: Column(
            children: [
              Expanded(child: Image.asset(allProducts[i].imagePath, fit: BoxFit.cover, width: double.infinity)),
              Padding(padding: const EdgeInsets.all(8.0), child: Column(children: [Text(allProducts[i].name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(allProducts[i].price, style: const TextStyle(color: Colors.green))])),
            ],
          ),
        ),
      ),
    );
  }
}

// --- SUB-PAGES ---
class CategoryPage extends StatelessWidget {
  final String category;
  final List<Product> products;
  const CategoryPage({super.key, required this.category, required this.products});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("$category Collection")),
      body: products.isEmpty ? const Center(child: Text("No items available.")) : GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.70, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetail(product: products[i]))),
          child: Card(child: Column(children: [Expanded(child: Image.asset(products[i].imagePath, fit: BoxFit.cover, width: double.infinity)), Padding(padding: const EdgeInsets.all(8.0), child: Text(products[i].name))])),
        ),
      ),
    );
  }
}

class ProductDetail extends StatefulWidget {
  final Product product;
  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  Color? selectedColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.product.imagePath, height: 300, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(widget.product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(widget.product.price, style: const TextStyle(fontSize: 20, color: Colors.green)),
            const SizedBox(height: 20),

            // Color Options
            const Text("Select Color", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: widget.product.colors.map((color) => GestureDetector(
                onTap: () => setState(() => selectedColor = color),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(color: selectedColor == color ? Colors.black : Colors.transparent, width: 2)
                  ),
                ),
              )).toList(),
            ),
            const Spacer(),

            // Purchase Option
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Added ${widget.product.name} to cart!"))
                  );
                },
                child: const Text("BUY NOW"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 20),
            _buildProfileItem(Icons.person, "Name", "Shubham Shimre"),
            _buildProfileItem(Icons.location_on, "Address", "Pune, Maharashtra"),
            _buildProfileItem(Icons.email, "Gmail", "shubham@example.com"),
            _buildProfileItem(Icons.phone, "Phone", "+91 98765 43210"),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: Icon(icon),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search for clothes...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 20),
            const Align(alignment: Alignment.centerLeft, child: Text("Suggestions")),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: ["Shirts", "Jeans", "Jackets", "Dresses", "Summer Wear"]
                  .map((tag) => Chip(label: Text(tag)))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.local_shipping, color: Colors.blue),
            title: Text("Order #1234 Shipped!"),
            subtitle: Text("Your package is on the way."),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.local_offer, color: Colors.green),
            title: Text("Flash Sale Alert"),
            subtitle: Text("Get 50% off on all shirts today."),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.person, color: Colors.orange),
            title: Text("Account Update"),
            subtitle: Text("Your profile has been verified."),
          ),
        ],
      ),
    );
  }
}