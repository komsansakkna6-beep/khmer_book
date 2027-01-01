import 'package:flutter/material.dart';
import 'menu_drawer.dart';
import 'product_detail_screen.dart';

class _ProductItem {
  final String name;
  final String price;
  final String location;
  final String image;
  final String description;

  const _ProductItem({
    required this.name,
    required this.price,
    required this.location,
    required this.image,
    required this.description,
  });

  Map<String, String> toMap() => {
        'name': name,
        'price': price,
        'location': location,
        'image': image,
        'description': description,
      };
}

class MarketplaceScreen extends StatelessWidget {
  final bool? isDark;
  final ValueChanged<bool>? onThemeChange;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenVideos;
  final VoidCallback? onOpenMarketplace;

  const MarketplaceScreen({
    super.key,
    this.isDark,
    this.onThemeChange,
    this.onOpenProfile,
    this.onOpenVideos,
    this.onOpenMarketplace,
  });

  // ignore: library_private_types_in_public_api
  static const List<_ProductItem> products = [
    _ProductItem(
      name: 'iPhone 15 Pro',
      price: '\$750',
      location: 'Phnom Penh',
      image:
          'https://storage.ghost.io/c/25/31/25312b2a-2d5b-4d01-ba92-e6755efc202c/content/images/size/w1920/2024/09/IMG_0575.3800638ec3544e7ea23ba746cbe36f54.jpg',
      description: 'iPhone 15 Pro in good condition.',
    ),
    _ProductItem(
      name: 'Lenovo Laptop',
      price: '\$450',
      location: 'Siem Reap',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFpYdBnjGExdNCqKgp6kXgTw0pjjW4zAPhbebZaw7y1-FJI2BbqP0gnw&s=10.jpg',
      description: 'Laptop for studying and working.',
    ),
    _ProductItem(
      name: 'Headphones',
      price: '\$35',
      location: 'Phnom Penh',
      image:
          'https://skullcandysingapore.com/cdn/shop/files/SkulllcandyCrusher_1080ANCProductDesign--09.webp?v=1793406320&width=3840.jpg',
      description: 'High quality headphones.',
    ),
    _ProductItem(
      name: 'Camera',
      price: '\$300',
      location: 'Kandal',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAcMmxCC-xzF_EAk6nDEyOQ5CIeMXjVYr-c8ux5KxUhOVUBwZ3HcfGKtzA&s=10.jpg',
      description: 'Camera for photography.',
    ),
    _ProductItem(
      name: 'iPad Air',
      price: '\$420',
      location: 'Phnom Penh',
      image:
          'https://www.engadget.com/engadget/apple-ipad-air-5th-generation-review-130019050/95382f30-a47c-11ec-b4ee-e7ced6ca0f82.jpg',
      description: 'iPad Air great for notes and drawing.',
    ),
    _ProductItem(
      name: 'Smart Watch',
      price: '\$120',
      location: 'Battambang',
      image:
          'https://www.cnet.com/wp-content/uploads/sites/2/apple-watch-12-series.jpg',
      description: 'Fitness and notification smart watch.',
    ),
    _ProductItem(
      name: 'Mechanical Keyboard',
      price: '\$55',
      location: 'Phnom Penh',
      image:
          'https://mambasnake.com/cdn/shop/articles/B_mechanical_vs_magnetic_keyboards_cover.png?v=1788263524.jpg',
      description: 'Compact wireless mechanical keyboard.',
    ),
    _ProductItem(
      name: 'Backpack',
      price: '\$25',
      location: 'Siem Reap',
      image:
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800',
      description: 'Durable everyday laptop backpack.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIsDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      drawer: KhmerbookMenuDrawer(
        isDark: isDark ?? currentIsDark,
        onThemeChange: onThemeChange ?? (_) {},
        onOpenProfile: onOpenProfile,
        onOpenVideos: onOpenVideos,
        onOpenMarketplace: onOpenMarketplace,
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
        ),
        titleSpacing: 0,
        title: const Text('Marketplace'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) {
          final product = products[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => ProductDetailScreen(
                    product: product.toMap(),
                  ),
                ),
              );
            },
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Image.network(
                      product.image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.price,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        Text(product.name),
                        Text(
                          product.location,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}