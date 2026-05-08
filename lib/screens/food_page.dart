import 'package:flutter/material.dart';
import '../moduls/number.dart';
import 'package:untitled/components/item.dart';

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  final List<ItemModel> foods = const [
    ItemModel(
        sound: 'sounds/food/sushi.wav',
        image: 'assets/images/food/sushi.png',
        jpName: 'Sushi',
        enName: 'sushi'),
    ItemModel(
        sound: 'sounds/food/ramen.wav',
        image: 'assets/images/food/noodle.png',
        jpName: 'Ramen',
        enName: 'noodle soup'),
    ItemModel(
        sound: 'sounds/food/rice.wav',
        image: 'assets/images/food/rice.png',
        jpName: 'Gohan',
        enName: 'rice'),
    ItemModel(
        sound: 'sounds/food/green_tea.wav',
        image: 'assets/images/food/greenleaf_120733.png',
        jpName: 'Ocha',
        enName: 'green tea'),
    ItemModel(
        sound: 'sounds/food/bento.wav',
        image: 'assets/images/food/lunchbox_pencilcase_school_icon_210004.png',
        jpName: 'Bento',
        enName: 'lunch box'),
    ItemModel(
        sound: 'sounds/food/gyoza.wav',
        image: 'assets/images/food/dumpling.png',
        jpName: 'Gyoza',
        enName: 'dumplings'),
    ItemModel(
        sound: 'sounds/food/water.wav',
        image: 'assets/images/food/water.png',
        jpName: 'Mizu',
        enName: 'water'),
    ItemModel(
        sound: 'sounds/food/tempura.wav',
        image: 'assets/images/food/tempura.png',
        jpName: 'Tenpura',
        enName: 'tempura'),
    ItemModel(
        sound: 'sounds/food/onigiri.wav',
        image: 'aassets/images/food/rice ball.png',
        jpName: 'Onigiri',
        enName: 'rice ball'),
    ItemModel(
        sound: 'sounds/food/miso_soup.wav',
        image: 'assets/images/food/miso.png',
        jpName: 'Misoshiru',
        enName: 'miso soup'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food & Drinks',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xffb03030),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Item(
            color: const Color(0xffd64045),
            number: foods[index],
          );
        },
        itemCount: foods.length,
      ),
    );
  }
}