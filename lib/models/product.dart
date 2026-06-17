class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String emoji;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
    required this.category,
  });
}

final List<Product> dummyProducts = [
  Product(
      id: '1',
      name: 'Sepatu Lari',
      description: 'Nyaman untuk jogging dan olahraga harian.',
      price: 450000,
      emoji: '👟',
      category: 'Sepatu'),
  Product(
      id: '2',
      name: 'Jaket Hoodie',
      description: 'Bahan tebal, cocok untuk cuaca dingin.',
      price: 320000,
      emoji: '🧥',
      category: 'Pakaian'),
  Product(
      id: '3',
      name: 'Topi Kasual',
      description: 'Gaya simpel untuk sehari-hari.',
      price: 95000,
      emoji: '🧢',
      category: 'Aksesori'),
  Product(
      id: '4',
      name: 'Tas Ransel',
      description: 'Kapasitas besar, ringan di punggung.',
      price: 275000,
      emoji: '🎒',
      category: 'Tas'),
  Product(
      id: '5',
      name: 'Jam Tangan',
      description: 'Elegan untuk formal maupun kasual.',
      price: 580000,
      emoji: '⌚',
      category: 'Aksesori'),
  Product(
      id: '6',
      name: 'Kacamata',
      description: 'UV protection, frame ringan.',
      price: 210000,
      emoji: '😎',
      category: 'Aksesori'),
  Product(
      id: '7',
      name: 'Kemeja Flanel',
      description: 'Motif kotak klasik, bahan lembut.',
      price: 185000,
      emoji: '👔',
      category: 'Pakaian'),
  Product(
      id: '8',
      name: 'Sneakers Putih',
      description: 'Cocok dipadukan dengan outfit apapun.',
      price: 390000,
      emoji: '👟',
      category: 'Sepatu'),
];
