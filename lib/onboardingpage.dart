import 'package:flutter/material.dart';
import 'package:shopdebby/homepage.dart';
import 'package:shopdebby/login.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _onboardingState();
}

class _onboardingState extends State<OnBoardingPage> {
  PageController page = PageController();
  int indexPage = 0;

  List<Map<String, String>> onBoardData = [
    {
      "title": "Debby Ecommerce",
      "subtitle": "Welcome to our Online Shop App",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7r991-lxuscsoznpgsfe.webp"
    },
    {
      "title": "Discover Various Products",
      "subtitle": "Find the best products for you",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-81ztf-me6uli9u721164.webp"
    },
    {
      "title": "New Brands Everyday",
      "subtitle": "Explore the latest brands available",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7ra0i-mbcbpuzux50966.webp"
    },
    {
      "title": "Wishlist Your Favorite Items",
      "subtitle": "add items to your wishlist for easy access",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7rasj-m2m88gkmwtl091.webp"
    },
    {
      "title": "Let's Get Started",
      "subtitle": "What are you waiting for? Let's shop now!",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7r98w-lmyad4nj3z1bc4.webp"
    }
  ];

  @override
  void initState() {
    super.initState();
    page = PageController();
    page.addListener(() {
      setState(() {
        indexPage = page.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: page,
              itemCount: onBoardData.length,
              itemBuilder: (context, index) {
                return OnboardingLayout(
                  title: onBoardData[index]['title']!,
                  subtitle: onBoardData[index]['subtitle']!,
                  image: onBoardData[index]['image']!,
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: indexPage == onBoardData.length - 1
                        ? TextButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => const LoginPage()),
                              );
                            },
                            child: const Text(
                              "Get Started",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ),
                ),

                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onBoardData.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: indexPage == index
                              ? Colors.black54
                              : Colors.blueAccent,
                        ),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      onPressed: () {
                        if (indexPage == onBoardData.length - 1) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                                builder: (context) => const LoginPage()),
                          );
                        } else {
                          page.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        }
                      },
                      icon: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    required this.title,
    required this.subtitle,
    required this.image,
  });

  final String title;
  final String subtitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(
          image,
          height: 350,
          width: 300,
          fit: BoxFit.fill,
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
