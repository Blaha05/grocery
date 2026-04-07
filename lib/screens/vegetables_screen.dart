import 'package:flutter/material.dart';
import '../models/product.dart';

// Припускаю, що AppState визначено у твоєму проекті для збереження вибраного продукту
// Якщо ні, переконайся, що імпортував відповідний файл.

class VegetablesScreen extends StatefulWidget {
  const VegetablesScreen({super.key});

  @override
  State<VegetablesScreen> createState() => _VegetablesScreenState();
}

class _VegetablesScreenState extends State<VegetablesScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  int _activeFilter = 0;
  final Set<String> _favorites = {};
  final Set<String> _cart = {};

  final _filters = [
    'Cabbage and lettuce (14)',
    'Cucumbers and tomatoes',
    'Onions and garlic (8)',
    'Peppers (7)',
    'Potatoes and beets',
  ];

  // Константи кольорів згідно з макетом
  final Color primaryPurple = const Color(0xFF2D0C57);
  final Color accentPurple = const Color(0xFF7203FF);
  final Color lightPurple = const Color(0xFFE2CBFF);
  final Color greenAction = const Color(0xFF0BCE83);
  final Color greyText = const Color(0xFF9586A8);

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Product> get _filtered => vegetables
      .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  // Функція для переходу на сторінку товару
  void _openProduct(Product p) {
    // Встановлюємо вибраний продукт у твій AppState
    // AppState.selectedProduct = p; 
    Navigator.pushNamed(context, '/item');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Декоративний елемент (зелень) у верхньому куті
          Positioned(
            top: -40,
            right: -30,
            child: Opacity(
              opacity: 0.12,
              child: Icon(Icons.eco, size: 280, color: Colors.greenAccent[400]),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                _buildSearch(),
                const SizedBox(height: 15),
                _buildFilters(),
                const SizedBox(height: 10),
                Expanded(child: _buildList()),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: accentPurple,
        unselectedItemColor: greyText,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.chevron_left_rounded, size: 32, color: primaryPurple),
          ),
          const SizedBox(height: 15),
          Text(
            'Vegetables',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: primaryPurple,
              letterSpacing: -0.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color(0xFFD9D0E3)),
        ),
        child: TextField(
          controller: _searchCtrl,
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: 'Search',
            hintStyle: TextStyle(color: greyText, fontSize: 16),
            prefixIcon: Icon(Icons.search, color: primaryPurple, size: 24),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        itemBuilder: (ctx, i) {
          final active = _activeFilter == i;
          return GestureDetector(
            onTap: () => setState(() => _activeFilter = i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: active ? lightPurple : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: active ? null : Border.all(color: const Color(0xFFD9D0E3)),
              ),
              child: Row(
                children: [
                  if (active) Icon(Icons.check, color: primaryPurple, size: 16),
                  if (active) const SizedBox(width: 6),
                  Text(
                    _filters[i],
                    style: TextStyle(
                      fontSize: 14,
                      color: active ? primaryPurple : greyText,
                      fontWeight: active ? FontWeight.w600 : FontWeight.normal,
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

  Widget _buildList() {
    final items = _filtered;
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: items.length,
      itemBuilder: (ctx, i) => _buildCard(items[i]),
    );
  }

  Widget _buildCard(Product p) {
    final isFav = _favorites.contains(p.id);
    final inCart = _cart.contains(p.id);
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Клік по картинці
          GestureDetector(
            onTap: () => _openProduct(p),
            child: Container(
              width: 177,
              height: 128,
              decoration: BoxDecoration(
                color: Color(int.parse('FF${p.colorHex}', radix: 16)).withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              // ТУТ МАЄ БУТИ child:
              child: ClipRRect( // Додаємо ClipRRect, щоб картинка не вилазила за заокруглені кути контейнера
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/img/item.jpg',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Опис та кнопки
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Клік по тексту назви
                GestureDetector(
                  onTap: () => _openProduct(p),
                  child: Text(
                    p.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${p.price.toStringAsFixed(2)} ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: primaryPurple,
                        ),
                      ),
                      TextSpan(
                        text: '€ / ${p.unit}',
                        style: TextStyle(fontSize: 14, color: greyText),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    // Кнопка обраного
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onTap: () => setState(() {
                          isFav ? _favorites.remove(p.id) : _favorites.add(p.id);
                        }),
                        child: Container(
                          width: 78,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFFD9D0E3)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : greyText,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Кнопка кошика
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () => setState(() {
                          inCart ? _cart.remove(p.id) : _cart.add(p.id);
                        }),
                        child: Container(
                          width: 78,
                          height: 40,
                          decoration: BoxDecoration(
                            color: greenAction,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            inCart ? Icons.check : Icons.shopping_cart_outlined,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}