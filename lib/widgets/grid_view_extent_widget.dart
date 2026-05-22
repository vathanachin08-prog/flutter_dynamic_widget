import 'package:flutter/material.dart';

class GridViewExtentWidget extends StatelessWidget {
  List<String> listImages;
  GridViewExtentWidget({super.key, required this.listImages});

  @override
  Widget build(BuildContext context) {
    return GridView.extent(
      padding: EdgeInsets.all(10),
      maxCrossAxisExtent: 200,
      mainAxisSpacing: 5,
      crossAxisSpacing: 10,
      children: List.generate(listImages.length, (index) {
        return Image.asset(listImages[index]);
      }),
    );
  }
}
