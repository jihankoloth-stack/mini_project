import 'package:flutter/material.dart';

class CategoryButton extends StatelessWidget {
  final String title;
  const new({super.key,
  required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: (){},
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF192653),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
     child: Text(title),
     );
  }
}