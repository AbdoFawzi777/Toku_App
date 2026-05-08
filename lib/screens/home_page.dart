import 'package:flutter/material.dart';
import 'package:untitled/screens/ColorPage.dart';
import 'package:untitled/screens/phrasesPage.dart';
import 'package:untitled/screens/animals_page.dart';
import 'package:untitled/screens/food_page.dart';
import 'family members.dart';
import 'numbers_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f0eb),
      appBar: AppBar(
        backgroundColor: const Color(0xff1d0d67),
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text('🦝', style: TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Toku',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Learn Japanese',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.1,
          children: [
            CategoryCard(
              icon: '🔢',
              label: 'Numbers',
              subtitle: '10 words',
              color: const Color(0xff2a9a9a),
              isNew: false,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NumbersPage()),
              ),
            ),
            CategoryCard(
              icon: '👨‍👩‍👧',
              label: 'Family',
              subtitle: '10 words',
              color: const Color(0xff3d8fc4),
              isNew: false,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FamilyMembersPage()),
              ),
            ),
            CategoryCard(
              icon: '🎨',
              label: 'Colors',
              subtitle: '8 words',
              color: const Color(0xff7a35a0),
              isNew: false,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Colorpage()),
              ),
            ),
            CategoryCard(
              icon: '💬',
              label: 'Phrases',
              subtitle: '9 phrases',
              color: const Color(0xffb84fb0),
              isNew: false,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const phrasesPage()),
              ),
            ),
            CategoryCard(
              icon: '🐾',
              label: 'Animals',
              subtitle: '10 words',
              color: const Color(0xffd4742a),
              isNew: true,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AnimalsPage()),
              ),
            ),
            CategoryCard(
              icon: '🍣',
              label: 'Food & Drinks',
              subtitle: '10 words',
              color: const Color(0xffc03838),
              isNew: true,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FoodPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String icon;
  final String label;
  final String subtitle;
  final Color color;
  final bool isNew;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.isNew,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(icon, style: const TextStyle(fontSize: 32)),
                const Spacer(),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const Positioned(
              bottom: 0,
              right: 0,
              child: Text(
                '›',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 22,
                ),
              ),
            ),
            if (isNew)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'NEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}