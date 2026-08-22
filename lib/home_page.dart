import 'package:flutter/material.dart';
import 'package:quiz_shell/widgets/benner.dart';
import 'package:quiz_shell/widgets/category_card.dart';
import 'package:quiz_shell/widgets/home_page_header.dart';
import 'package:quiz_shell/widgets/title_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userImageUrl = "asset/forid.jpg";
  String userName = "Forid";
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              HomePageHeader(userName: userName, userImageUrl: userImageUrl),
              BennerCard(),
              TitleSection(label: "Subject"),
               SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 child: Row(
                   spacing: 16,
                   children: [
                     CategoryCard(title: "Math",imageFilename:"math.png"),
                     CategoryCard(title: "Chemistry",imageFilename:"chemistry.png"),
                     CategoryCard(title: "Computer",imageFilename:"computer.png"),
                     CategoryCard(title: "Biology",imageFilename:"biology.png"),
                   ],
                 ),
               ),
              TitleSection(label: "Recent"),



            ],
          ),
        ),
      ),
    );
  }
}
