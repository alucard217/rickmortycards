import 'package:flutter/material.dart';

class PhotoCard extends StatelessWidget{
  final double height = 200;
  final double width = 130;

  final Widget characterInfo;

  const PhotoCard({super.key, required this.characterInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: EdgeInsetsGeometry.all(25),
      margin: EdgeInsetsGeometry.all(20),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: characterInfo,
    );
  }

}