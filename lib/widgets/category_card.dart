import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.title, required this.imageFilename});
  final String title;
  final String imageFilename;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> print("tapped $title"),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
            color: Color(0xfffeeafe),
            borderRadius: BorderRadius.circular(12)
        ),
        width: 180,
        height: 120,
        child: Stack(
          children: [
            Align(alignment: Alignment.bottomRight,child: Image.asset("asset/category/$imageFilename", height: 84,),),
            Align(alignment: Alignment.topLeft,child: Padding(padding: EdgeInsets.all(16),
              child: Text( title, style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),),
            ),)
          ],

        ),
      ),
    );
  }
}
