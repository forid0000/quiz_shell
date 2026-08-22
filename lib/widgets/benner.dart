import 'package:flutter/material.dart';

class BennerCard extends StatelessWidget {
  const BennerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return             Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage("asset/card_image.png"), fit: BoxFit.cover),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              "Play and Win",
              style: TextStyle(fontSize: 28, fontWeight:FontWeight.w900, color: Colors.white )
          ),
          Text(
              "Start a quiz now and enjoy",
              style: TextStyle(fontSize: 16, fontWeight:FontWeight.w500, color: Colors.white  )
          ),
          SizedBox(height: 18,),
          ElevatedButton(onPressed: (){},
              style: ButtonStyle(shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
                  fixedSize: WidgetStatePropertyAll(Size.fromWidth(125))
              ),
              child:Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Get Started",
                    style: TextStyle(color: Color(0xff220c87), fontSize: 16,fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded)

                ],))
        ],

      ),
    );

  }
}
