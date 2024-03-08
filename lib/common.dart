import 'package:flutter/material.dart';

BoxDecoration baseBackgroundDecoration =
BoxDecoration(
  borderRadius: BorderRadius.only(
//    bottomLeft: Radius.circular(20.0),
   bottomRight: Radius.circular(30.0),
 ),
   image: DecorationImage(
     image: AssetImage("images/app_images/bac.png"),
     fit: BoxFit.cover,
   ),
  color: Colors.white,
);