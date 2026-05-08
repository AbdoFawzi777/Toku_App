import 'package:flutter/material.dart';
import '../components/phrase_item.dart';
import '../moduls/number.dart';

class phrasesPage extends StatelessWidget {
  const phrasesPage({super.key});

  final List<ItemModel> phrases = const [
    ItemModel(
        sound: 'sounds/phrases/dont_forget_to_subscribe.wav',
        image: '',
        jpName: 'Kōdoku o wasurenaide kudasai',
        enName: 'dont forget to subscribe'),
    ItemModel(
        sound: 'sounds/phrases/i_love_anime.wav',
        image: '',
        jpName: 'Watashi wa anime ga daisukidesu',
        enName: 'i love anime'),
    ItemModel(
        sound: 'sounds/phrases/i_love_programming.wav',
        image: '',
        jpName: 'Purōguramingu ga daisukidesu',
        enName: 'i love programming'),
    ItemModel(
        sound: 'sounds/phrases/programming_is_easy.wav',
        image: '',
        jpName: 'Purōguramingu wa kantandesu',
        enName: 'programming is easy'),
    ItemModel(
        sound: 'sounds/phrases/where_are_you_going.wav',
        image: '',
        jpName: 'Doko ni iku no?',
        enName: 'where are you going'),
    ItemModel(
        sound: 'sounds/phrases/what_is_your_name.wav',
        image: '',
        jpName: 'Namae wa nandesu ka?',
        enName: 'what is your name'),
    ItemModel(
        sound: 'sounds/phrases/are_you_coming.wav',
        image: '',
        jpName: 'Hai, kimasu',
        enName: 'are you coming?'),
    ItemModel(
        sound: 'sounds/phrases/yes_im_coming.wav',
        image: '',
        jpName: 'Namae wa nandesu ka?',
        enName: 'yes im coming'),
    ItemModel(
        sound: 'sounds/phrases/how_are_you_feeling.wav',
        image: '',
        jpName: 'Go kibun wa ikagadesu ka',
        enName: 'How are you feeling?'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Phrases',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xff1d0d67),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return PhrasesItem(
            color: const Color(0xffc157b1),
            item: phrases[index],
            index: index,
          );
        },
      ),
    );
  }
}