import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _name = TextEditingController(text: 'Alexandra Smith');
  final _card = TextEditingController(text: '4747 4747 4747 4747');
  final _expiry = TextEditingController(text: '07/21');
  final _cvc = TextEditingController(text: '474');

  @override
  void dispose() {
    _name.dispose();
    _card.dispose();
    _expiry.dispose();
    _cvc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F5), // Світло-сірий фон як на макеті
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFF2D0C57)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Credit / Debit card',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D0C57),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _cardVisual(),
                  const SizedBox(height: 20),
                  Center(
                    child: Icon(Icons.photo_camera_outlined, 
                      color: Colors.grey.shade400, size: 32),
                  ),
                  const SizedBox(height: 20),
                  _field('Name on card', _name),
                  const SizedBox(height: 20),
                  _field(
                    'Card number', 
                    _card, 
                    suffix: _masterCardLogo(width: 30),
                    keyboard: TextInputType.number
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: _field('Expiry date', _expiry)),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _field(
                          'CVC', 
                          _cvc, 
                          suffix: Icon(Icons.credit_card, color: Colors.grey.shade300)
                        )
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
          _useBtn(),
        ],
      ),
    );
  }

  Widget _cardVisual() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFB993D6), Color(0xFF8CA6DB)], // Схожий градієнт з макета
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: _masterCardLogo(width: 45),
          ),
          const Spacer(),
          Text(
            _card.text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              letterSpacing: 2,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _name.text.toUpperCase(),
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
              Text(
                _expiry.text,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _masterCardLogo({required double width}) {
    return SizedBox(
      width: width,
      child: Stack(
        children: [
          Container(
            width: width * 0.6,
            height: width * 0.6,
            decoration: const BoxDecoration(color: Color(0xFFEB001B), shape: BoxShape.circle),
          ),
          Positioned(
            left: width * 0.35,
            child: Container(
              width: width * 0.6,
              height: width * 0.6,
              decoration: BoxDecoration(color: const Color(0xFFFF5F00).withOpacity(0.8), shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, {Widget? suffix, TextInputType keyboard = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF9586A8), fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFD9D0E3)),
          ),
          child: TextField(
            controller: ctrl,
            keyboardType: keyboard,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              suffixIcon: suffix != null ? Padding(
                padding: const EdgeInsets.all(12.0),
                child: suffix,
              ) : null,
            ),
            style: const TextStyle(color: Color(0xFF2D0C57), fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _useBtn() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Твоя логіка успіху
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0BCE83), // Яскравий зелений з макета
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: const Text(
          'USE THIS CARD',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
    );
  }
}