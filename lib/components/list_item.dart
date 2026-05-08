import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../moduls/number.dart';

class ListItem extends StatelessWidget {
  const ListItem({
    Key? key,
    required this.item,
    required this.color,
  }) : super(key: key);
  final ItemModel item;

  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
        children: [
          Container(
              color: const Color(0xffFFF6DC), child: Image.asset(item.image!)),
          Expanded(child: ItemInfo(item: item)),
        ],
      ),
    );
  }
}
class PhrasesItem extends StatelessWidget {
  const PhrasesItem({super.key, required this.item, required this.color});
  final ItemModel item;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // تم التغيير من number إلى item
                  Text(item.jpName ,style: TextStyle(color: Colors.white , fontSize: 18)),
                  Text(item.enName,style: TextStyle(color: Colors.white , fontSize: 18)),
                ],
              ),
            )
            ,Spacer(
              flex: 1,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
            ),
            IconButton(onPressed:() async{
              final player = AudioPlayer();
              // تم التغيير من number إلى item
              player.play(AssetSource(item.sound));
            } ,icon:const Icon(
              Icons.play_arrow,
              color: Colors.indigoAccent,
              size: 30,
            ))




          ]
      ),
    );
  }
}
class ItemInfo extends StatelessWidget {
  const ItemInfo({super.key, required this.item});
  final ItemModel item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Column(

          ),
        ),
      ],
    );
  }
}