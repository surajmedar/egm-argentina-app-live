import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';


class CommonLoader extends StatelessWidget {
  const CommonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Colors.blueAccent,),
          SizedBox(height: 12,),
          Text("Loading...",
            style: TextStyle(fontSize: mediumFont,
                color: Colors.black),)
        ],
      ),
    );
  }
}
