
import 'package:flutter/material.dart';
import 'package:toku/screens/colors_page.dart';
import 'package:toku/screens/family_members.dart';
import 'package:toku/screens/numbers_page.dart';
import 'package:toku/screens/phrases_page.dart';
import '/components/category_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F6FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5388D0),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Toku",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Welcome to Toku!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF345B91),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Choose a category and start learning.",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF718096),
                ),
              ),

              const SizedBox(height: 25),

              Catrgory(
                color: const Color(0xFFE7A09A),
                text: "Number",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return NumbersPage();
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              Catrgory(
                color: const Color(0xFFEDCE93),
                text: "Family Members",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return FamilyMembersPage();
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              Catrgory(
                color: const Color(0xFFA7BEA6),
                text: "Colors",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return ColorsPage();
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),

              Catrgory(
                color: const Color(0xFFB8B6DD),
                text: "Phrases",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return PhrasesPage();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
