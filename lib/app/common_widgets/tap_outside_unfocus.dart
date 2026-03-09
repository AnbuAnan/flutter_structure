import 'package:flutter/material.dart';

/// Simple wrapper that will clear focus when a tap is detected outside its boundaries
class TapOutsideUnfocus extends StatelessWidget {
  final Widget child;
  

  TapOutsideUnfocus({required this.child});

  @override
  Widget build(BuildContext context) {
    return 
      GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: this.child
      );
}
}