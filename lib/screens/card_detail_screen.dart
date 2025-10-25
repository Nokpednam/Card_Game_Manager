import 'package:flutter/material.dart';
import '../models/card_item.dart';

class CardDetailScreen extends StatelessWidget {
  final CardItem card;
  const CardDetailScreen({super.key, required this.card});

  // ฟังก์ชันสร้างดาวตามเลเวล
  List<Widget> buildLevelStars(int level) {
    return List.generate(
      level,
      (index) => const Icon(Icons.star, color: Colors.amber, size: 20),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2E),
      appBar: AppBar(
        title: Text(card.name, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF2B2B3C),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (card.imagePath.isNotEmpty)
                Image.network(card.imagePath, height: 240, fit: BoxFit.contain),
              const SizedBox(height: 16),

              // แถวดาว
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  card.level,
                  (index) =>
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                ),
              ),

              const SizedBox(height: 12),

              // ชื่อการ์ด
              Text(
                card.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // ประเภท & ธาตุ
              Text(
                'ประเภท: ${card.type} | ธาตุ: ${card.element}',
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 8),

              // ATK / DEF
              Text(
                'ATK: ${card.power}    DEF: ${card.defense}',
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 8),

              // ความหายาก
              Text(
                'ระดับความหายาก: ${card.rarity}',
                style: const TextStyle(
                  color: Colors.lightBlueAccent,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 20),

              // กล่องเขียนความสามารถ
              Container(
                padding: const EdgeInsets.all(14),
                margin: const EdgeInsets.symmetric(horizontal: 30),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF2CC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'ความสามารถของการ์ด',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF5C4033),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      card.ability,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
