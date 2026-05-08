import 'package:flutter/material.dart';
import '../moduls/number.dart';
import 'package:untitled/components/item.dart';

class Colorpage extends StatelessWidget {
  const Colorpage({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
        sound: 'sounds/colors/black.wav' ,
        image: 'assets/images/colors/color_black.png',
        jpName: 'Kuro',
        enName: 'black'),
    ItemModel(
        sound: 'sounds/colors/brown.wav',
        image: 'assets/images/colors/color_brown.png',
        jpName: 'Chairo',
        enName: 'brown'),
    ItemModel(
        sound: 'sounds/colors/dusty yellow.wav',
        image: 'assets/images/colors/color_dusty_yellow.png',
        jpName: 'Kusunda kiiro',
        enName: 'Dusty yellow'),
    ItemModel(
        sound: 'sounds/colors/gray.wav',
        image: 'assets/images/colors/color_gray.png',
        jpName: 'Haiiro',
        enName: 'gray'),
    ItemModel(
        sound: 'sounds/colors/green.wav',
        image: 'assets/images/colors/color_green.png',
        jpName: 'Midori',
        enName: 'green'),
    ItemModel(
        sound: 'sounds/colors/red.wav',
        image: 'assets/images/colors/color_red.png',
        jpName: 'Aka',
        enName: 'red'),
    ItemModel(
        sound: 'sounds/colors/white.wav',
        image: 'assets/images/colors/color_white.png',
        jpName: 'Shiro',
        enName: 'white'),
    ItemModel(
        sound: 'sounds/colors/yellow.wav',
        image: 'assets/images/colors/yellow.png',
        jpName: 'Kiiro',
        enName: 'yellow'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'phrases',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xff9e12b6),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return Item(
              color: Color(0xff79359f),
              number: numbers[index]);
        },
        itemCount: numbers.length,
      ),
    );
  }

//   List<Widget> getList(List<Number> numbers) {
//     List<Widget> itemsList = [];
//
//     for (int i = 0; i < numbers.length; i++) {
//       itemsList.add(
//         Item(number: numbers[i]),
//       );
//     }
//
//     return itemsList;
//   }
}