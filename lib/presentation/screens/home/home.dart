import 'package:chop_life/routes.dart';
import 'package:chop_life/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../widgets/logo_widget.dart';
import '../../providers/home_page_provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final PageController _controller = PageController();
  final List<Map<String, String>> _page = const [
    {
      "image": "assets/images/food1.png",
      "title": "Good food only",
      "subtitle":
          "Order delicious food from the best delivery"
          "\nbrands around you.",
    },
    {
      "image": "assets/images/slide2.jpg",
      "title": "Snacks, drinks & essentials",
      "subtitle":
          "Need it now? No worries. Shop from a"
          "\nselection of everyday products delivered in"
          "\nunder 1hr",
    },
    {
      "image": "assets/images/slide3.png",
      "title": "Get everything in 1 order!",
      "subtitle":
          "Order from different restaurants & shops"
          "\nand have everything delivered in a single"
          "\norder!",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: PageView.builder(
          controller: _controller,
          itemCount: _page.length,
          onPageChanged: (index) {
            provider.setPage(index);
          },
          itemBuilder: (BuildContext context, int index) {
            final page = _page[index];
            return Expanded(
              child: Column(
                children: [
                  Center(child: LogoWidget(color: const Color(0xFFF62316))),
                  SizedBox(height: 40),
                  //
                  // CircleAvatar(
                  //   radius: 150,
                  //   backgroundImage: AssetImage(page["image"]!, ),
                  // ),
                  ClipOval(
                    child: Image.asset(
                      page["image"]!,
                      width: 346,
                      height: 342,
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 10),
                  Text(
                    page["title"]!,
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 5),
                  Text(
                    page["subtitle"]!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFBCBCBC),
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 80),
                  Consumer<HomeProvider>(
                    builder: (BuildContext context, value, Widget? child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_page.length, (index) {
                          return Container(
                            margin: EdgeInsets.all(2),
                            height: 8,
                            width: 8,
                            decoration: BoxDecoration(
                              border: provider.currentIndex == index
                                  ? null
                                  : Border.all(color: Colors.black26),
                              shape: BoxShape.circle,
                              color: provider.currentIndex == index
                                  ? Color(0xFFBCBCBC)
                                  : Colors.white,
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  SizedBox(height: 50),

                  CustomButton(
                    text: provider.currentIndex == _page.length - 1
                        ? "Get started"
                        : "next",
                    onTap: () {
                      if (provider.currentIndex == _page.length - 1) {
                        Get.offNamed(AppRoutes.signUp);
                      } else {
                        _controller.nextPage(
                          duration: const Duration(microseconds: 500),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
