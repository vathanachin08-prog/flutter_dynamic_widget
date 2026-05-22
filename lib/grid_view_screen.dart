import 'package:flutter/material.dart';
import 'package:flutter_dynamic_widget/widgets/grid_view_extent_widget.dart';

class GridViewScreen extends StatefulWidget {
  GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
  List<String> imageList = [];
  bool isExtent = true;
  @override
  void initState() {
    super.initState();
    _initData();
  }

  _initData() {
    imageList.add("assets/1.jpg");
    imageList.add("assets/2.jpg");
    imageList.add("assets/3.jpg");
    imageList.add("assets/4.jpg");
    imageList.add("assets/5.jpg");
    imageList.add("assets/6.jpg");
    imageList.add("assets/7.jpg");
    imageList.add("assets/6.jpg");
    imageList.add("assets/7.jpg");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan,
        onPressed: () {
          setState(() {
            isExtent = !isExtent;
          });
        },
        child: isExtent
            ? Icon(Icons.ac_unit, color: Colors.white)
            : Icon(Icons.star, color: Colors.white),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Grid View"), backgroundColor: Colors.cyan),
      body: isExtent
          ? GridViewExtentWidget(listImages: imageList)
          : _gridViewCount(imageList),
    );
  }
  // it move to folder grid_view_extent_widget
  _gridViewExtent(List<String> listImages) {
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

  _gridViewCount(List<String> listImages) {
    return GridView.count(
      padding: EdgeInsets.all(10),
      crossAxisCount: 3,
      mainAxisSpacing: 5,
      crossAxisSpacing: 10,
      children: List.generate(listImages.length, (index) {
        return Image.asset(listImages[index]);
      }),
    );
  }
}
