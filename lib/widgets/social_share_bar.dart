import 'package:flutter/material.dart';

class SocialShareBar extends StatelessWidget {
  const SocialShareBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(

      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        Text(
          "Quick share to:",
          style: TextStyle(
            fontSize:12,
            color: Colors.grey,
          ),
        ),

        SizedBox(width:10),

        Icon(Icons.camera_alt,color: Colors.pink),

        SizedBox(width:10),

        Icon(Icons.facebook,color: Colors.blue),

        SizedBox(width:10),

        Icon(Icons.telegram,color: Colors.blue),

      ],
    );
  }
}