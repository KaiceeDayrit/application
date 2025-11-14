import 'package:flutter/material.dart';
import 'package:sweetbytes/profile.dart';
import 'package:sweetbytes/recipe.dart';
import 'package:sweetbytes/weather.dart';
import 'diary.dart';

// --- Recipe Model ---
class RecipeItem {
  final String title;
  final String image;
  final String category;

  const RecipeItem({
    required this.title,
    required this.image,
    required this.category,
  });
}

// --- Categories ---
const List<String> _categories = ["Cake", "Donut", "Cookies", "Cupcake"];

// --- All Items (Full List) ---
const List<RecipeItem> _allItems = [
  // Cake
  RecipeItem(title: "Special Strawberry with Cherry Cake", image: "assets/image/strawberry_cake.png", category: "Cake"),
  RecipeItem(title: "Chocolate with Strawberry Cake", image: "assets/image/choco_cake.png", category: "Cake"),
  RecipeItem(title: "Ube with Blueberry Cake", image: "assets/image/ube_cake.png", category: "Cake"),
  RecipeItem(title: "Cookies and Cream Cake", image: "assets/image/cookies_cream_cake.png", category: "Cake"),

  // Donut
  RecipeItem(title: "Classic Chocolate with Sprinkles Donut", image: "assets/image/donut_choco.png", category: "Donut"),
  RecipeItem(title: "Blueberry with Sprinkles Donut", image: "assets/image/donut_blueberry.png", category: "Donut"),
  RecipeItem(title: "Caramel Donut", image: "assets/image/donut_caramel.png", category: "Donut"),
  RecipeItem(title: "Matcha with Pistachio Donut", image: "assets/image/donut_matcha.png", category: "Donut"),

  // Cookies
  RecipeItem(title: "Red Velvet Cookies with White Chocolate Chips", image: "assets/image/cookies_red_velvet.png", category: "Cookies"),
  RecipeItem(title: "Classic Butter Cookies", image: "assets/image/cookies_butter.png", category: "Cookies"),
  RecipeItem(title: "Black Cocoa Cookies with Candy Eyeballs", image: "assets/image/cookies_black_cocoa.png", category: "Cookies"),
  RecipeItem(title: "Blueberry-Filled Cookies", image: "assets/image/cookies_blueberry.png", category: "Cookies"),

  // Cupcake
  RecipeItem(title: "Castel Caramel Cupcake", image: "assets/image/cupcake_caramel.png", category: "Cupcake"),
  RecipeItem(title: "Oreo Cupcake", image: "assets/image/cupcake_oreo.png", category: "Cupcake"),
  RecipeItem(title: "Pastel-Themed Vanilla Cupcake", image: "assets/image/cupcake_pastel.png", category: "Cupcake"),
  RecipeItem(title: "Chocolate Blueberry Cupcake", image: "assets/image/cupcake_blueberry.png", category: "Cupcake"),
];

// --- Home Page ---
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _selectedCategory = "Cake";
  int _selectedIndex = 2;

  List<RecipeItem> get _filteredItems =>
      _allItems.where((item) => item.category == _selectedCategory).toList();

  String _getCategoryIcon(String category) {
    switch (category) {
      case "Cake":
        return "assets/image/cake.png";
      case "Donut":
        return "assets/image/donut.png";
      case "Cookie":
        return "assets/image/cookies.png";
      case "Cupcake":
        return "assets/image/cupcake.png";
      default:
        return "assets/image/cake.png";
    }
  }

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const Diary(),
      const WeatherScreen(),
      _buildHomePage(),
      const Profile(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F3FB),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFFDEAA),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/icons/diaryy.png')), label: 'Diary'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/icons/cloudy-day.png')), label: 'Weather'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/icons/home.png')), label: 'Home'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/icons/user.png')), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomePage() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Header ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "What would\nyou like to\neat?",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                    height: 1.3,
                  ),
                ),
                Image.asset("assets/image/chef.png", height: 130),
              ],
            ),
            const SizedBox(height: 25),

            // --- Categories ---
            const Text(
              "Discover by category",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _categories.map((category) {
                  final bool isSelected = category == _selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = category),
                    child: Container(
                      margin: const EdgeInsets.only(right: 14),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFFFDEAA) : const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        children: [
                          Image.asset(_getCategoryIcon(category), height: 40),
                          const SizedBox(height: 4),
                          Text(
                            category,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 25),

            // --- Popular Items ---
            Text(
              "Popular ${_selectedCategory}s",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                itemCount: _filteredItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  final item = _filteredItems[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeScreen(
                            title: item.title,
                            imagePath: item.image,
                            category: '',
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12.withOpacity(0.1),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(50),
                              topRight: Radius.circular(50),
                            ),
                            child: Container(
                              color: const Color(0xFFF5F5F5),
                              height: 130,
                              width: double.infinity,
                              alignment: Alignment.center,
                              child: Image.asset(
                                item.image,
                                fit: BoxFit.contain,
                                height: 100,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(7.0),
                            child: Text(
                              item.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
