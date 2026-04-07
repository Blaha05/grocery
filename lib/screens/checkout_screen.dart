import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _delivery = 2; // Drone selected by default
  bool _nonContact = true;

  final Color primaryPurple = const Color(0xFF2D0C57);
  final Color accentPurple = const Color(0xFF7203FF);
  final Color greyText = const Color(0xFF9586A8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Ця кнопка поверне нас на головний екран з таб-баром
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: primaryPurple),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Checkout',
          style: TextStyle(color: primaryPurple, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  _buildSectionHeader('Payment method'),
                  const SizedBox(height: 15),
                  _buildPaymentRow(),
                  const SizedBox(height: 35),
                  _buildSectionHeader('Delivery address'),
                  const SizedBox(height: 15),
                  _buildAddressRow(),
                  const SizedBox(height: 35),
                  _buildSectionHeader('Delivery options'),
                  const SizedBox(height: 15),
                  _buildDeliveryOptions(),
                  const SizedBox(height: 30),
                  _buildNonContactRow(),
                  const SizedBox(height: 40),
                  // Додаємо кнопку підтвердження замість таб-бару
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar ВИДАЛЕНО, щоб не дублювати панель
    );
  }

  Widget _buildSectionHeader(String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title, 
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryPurple)
      ),
      TextButton(
        onPressed: () {
          // ЛОГІКА ПЕРЕХОДУ:
          if (title == 'Payment method') {
            Navigator.pushNamed(context, '/payment'); 
            // Переконайся, що в main.dart у тебе зареєстрований роут '/payment'
          } else {
            // Тут може бути логіка для зміни адреси, якщо треба
            print('Change $title');
          }
        },
        child: Text(
          'CHANGE', 
          style: TextStyle(color: accentPurple, fontWeight: FontWeight.bold, fontSize: 14)
        ),
      ),
    ],
  );
}

  Widget _buildPaymentRow() {
    return Row(
      children: [
        Icon(Icons.credit_card, color: primaryPurple, size: 28),
        const SizedBox(width: 20),
        Text('**** **** **** 4747', style: TextStyle(fontSize: 17, color: greyText, letterSpacing: 1.2)),
      ],
    );
  }

  Widget _buildAddressRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.home_outlined, color: primaryPurple, size: 28),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            'Alexandra Smith\nCesu 31 k-2 5.st, SIA Chili\nRiga\nLV-1012\nLatvia',
            style: TextStyle(fontSize: 17, color: greyText, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryOptions() {
    final options = [
      {'icon': Icons.directions_walk, 'label': "I'll pick it up myself"},
      {'icon': Icons.pedal_bike, 'label': 'By courier'},
      {'icon': Icons.airplanemode_active, 'label': 'By Drone'},
    ];

    return Column(
      children: List.generate(options.length, (index) {
        final isSelected = _delivery == index;
        return GestureDetector(
          onTap: () => setState(() => _delivery = index),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Icon(
                  options[index]['icon'] as IconData,
                  color: isSelected ? accentPurple : primaryPurple.withOpacity(0.6),
                  size: 26,
                ),
                const SizedBox(width: 20),
                Text(
                  options[index]['label'] as String,
                  style: TextStyle(
                    fontSize: 17,
                    color: isSelected ? accentPurple : greyText,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                const Spacer(),
                if (isSelected) Icon(Icons.check, color: accentPurple),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildNonContactRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Non-contact-delivery', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryPurple)),
        CupertinoSwitch(
          value: _nonContact,
          activeColor: const Color(0xFFE2CBFF),
          onChanged: (val) => setState(() => _nonContact = val),
        ),
      ],
    );
  }
}