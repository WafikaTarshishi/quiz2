import 'package:flutter/material.dart';

class AnsweredButtons extends StatelessWidget {
  final String text;
  final void Function() onTap;
  const AnsweredButtons({ required this.text, required this.onTap,super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center
      ,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [ElevatedButton(onPressed: onTap, child: Text(text),)],
    ),);
  }
}
