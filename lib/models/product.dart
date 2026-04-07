class Product {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String weight;
  final String origin;
  final String description;
  final String colorHex;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.unit,
    required this.weight,
    required this.origin,
    required this.description,
    required this.colorHex,
  });
}

// Simple global state for selected product (no provider needed)
class AppState {
  static Product? selectedProduct;
}

final List<Product> vegetables = [
  const Product(
    id: '1',
    name: 'Boston Lettuce',
    price: 1.10,
    unit: 'piece',
    weight: '~150 gr / piece',
    origin: 'Spain',
    description:
        'Lettuce is an annual plant of the daisy family, Asteraceae. It is most often grown as a leaf vegetable, but sometimes for its stem and seeds. Lettuce is most often used for salads, although it is also seen in other kinds of food, such as soups, sandwiches and wraps, it can also be grilled.',
    colorHex: 'E8F5E9',
  ),
  const Product(
    id: '2',
    name: 'Purple Cauliflower',
    price: 1.85,
    unit: 'kg',
    weight: '~500 gr',
    origin: 'Italy',
    description:
        'Purple cauliflower is a natural variation of traditional cauliflower. The purple color comes from the presence of anthocyanins. It has a milder, slightly nuttier flavor compared to white cauliflower.',
    colorHex: 'F3E5F5',
  ),
  const Product(
    id: '3',
    name: 'Savoy Cabbage',
    price: 1.45,
    unit: 'kg',
    weight: '~800 gr',
    origin: 'Germany',
    description:
        'Savoy cabbage is a winter vegetable and a variety of Brassica oleracea. It is a good source of Vitamin C and dietary fiber. It is often used in soups and stews.',
    colorHex: 'E8F5E9',
  ),
  const Product(
    id: '4',
    name: 'Cucumber',
    price: 0.89,
    unit: 'piece',
    weight: '~200 gr',
    origin: 'Netherlands',
    description:
        'Fresh greenhouse cucumber. Perfect for salads and fresh snacking. High water content, refreshing and crispy.',
    colorHex: 'F1F8E9',
  ),
  const Product(
    id: '5',
    name: 'Tomatoes',
    price: 2.20,
    unit: 'kg',
    weight: '~1 kg pack',
    origin: 'Spain',
    description:
        'Juicy ripe tomatoes perfect for salads, sauces and cooking. Rich in lycopene and vitamin C.',
    colorHex: 'FFEBEE',
  ),
  const Product(
    id: '6',
    name: 'Bell Pepper',
    price: 1.65,
    unit: 'piece',
    weight: '~180 gr',
    origin: 'Hungary',
    description:
        'Sweet bell peppers in mixed colors. Great source of vitamin C and antioxidants. Perfect raw or cooked.',
    colorHex: 'FFF8E1',
  ),
];

// Emoji map for products
const Map<String, String> productEmoji = {
  '1': '🥬',
  '2': '🫛',
  '3': '🥦',
  '4': '🥒',
  '5': '🍅',
  '6': '🫑',
};


