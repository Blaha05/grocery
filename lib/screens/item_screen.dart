import 'package:flutter/material.dart';
import '../models/product.dart';

class ItemScreen extends StatefulWidget {
  const ItemScreen({super.key});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  bool _isFav = false;
  final int _qty = 1;
  int _dot = 0;

  // Константи кольорів з макету
  final Color primaryPurple = const Color(0xFF2D0C57);
  final Color greyText = const Color(0xFF9586A8);
  final Color greenAccent = const Color(0xFF0BCE83);

  Product get _p => AppState.selectedProduct ?? Product(
        id: '1',
        name: 'Boston Lettuce',
        price: 1.10,
        unit: 'piece',
        weight: '~150 gr / piece',
        origin: 'Spain',
        description:
            'Lettuce is an annual plant of the daisy family, Asteraceae. It is most often grown as a leaf vegetable, but sometimes for its stem and seeds. Lettuce is most often used for salads, although it is also seen in other kinds of food, such as soups, sandwiches and wraps, it can also be grilled.',
        colorHex: 'E8F5E9',
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. Фото на весь верхній фон
          _buildHero(),

          // 2. Контентна частина (заокруглений білий блок)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.65,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF6F5F5), // Світло-сірий фон контенту
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
                      child: _buildDetails(),
                    ),
                  ),
                  _buildAddToCartAction(),
                ],
              ),
            ),
          ),
          
          // 3. Кнопка "Назад" поверх всього
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, top: 10),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.4,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Спроба відобразити фото, якщо його немає - колір з емодзі
          Image.asset(
            'assets/img/item.jpg',
            fit: BoxFit.cover, // як фото має вписуватися в розміри
          ),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _p.name,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: primaryPurple,
          ),
        ),
        const SizedBox(height: 12),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '${_p.price.toStringAsFixed(2)} ',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryPurple),
              ),
              TextSpan(
                text: '€ / ${_p.unit}',
                style: TextStyle(fontSize: 20, color: greyText),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _p.weight,
          style: const TextStyle(fontSize: 17, color: Color(0xFF06BE77), fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 32),
        Text(
          _p.origin,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryPurple),
        ),
        const SizedBox(height: 12),
        Text(
          _p.description,
          style: TextStyle(fontSize: 16, color: greyText, height: 1.5),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildAddToCartAction() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      decoration: const BoxDecoration(
        color: Color(0xFFF6F5F5),
      ),
      child: Row(
        children: [
          // Кнопка серця
          GestureDetector(
            onTap: () => setState(() => _isFav = !_isFav),
            child: Container(
              width: 78,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFFD9D0E3)),
              ),
              child: Icon(
                _isFav ? Icons.favorite : Icons.favorite_border,
                color: _isFav ? Colors.redAccent : greyText,
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Кнопка Add to Cart
          Expanded(
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: greenAccent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart_outlined),
                    SizedBox(width: 10),
                    Text('ADD TO CART', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}