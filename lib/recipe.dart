import 'package:flutter/material.dart';

class RecipeScreen extends StatefulWidget {
  final String title;
  final String imagePath;
  final String category;

  const RecipeScreen({
    super.key,
    required this.title,
    required this.imagePath,
    required this.category,
  });

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  int _selectedStars = 4; // Default selected rating
  int _totalReviews = 48; // Example total reviews

  // 🧁 All Dessert Recipes
  Map<String, dynamic> _getRecipeDetails(String title) {
    switch (title) {
    // 🎂 CAKES
      case "Special Strawberry with Cherry Cake":
        return {
          "description":
          "A fruity, creamy layered cake topped with fresh strawberries and cherries.",
          "ingredients": [
            "1 ½ cups all-purpose flour",
            "1 cup sugar",
            "½ cup butter",
            "2 eggs",
            "½ cup milk",
            "1 tsp vanilla extract",
            "1 cup sliced strawberries",
            "½ cup cherries",
            "1 tsp baking powder"
          ],
          "steps": [
            "Preheat oven to 175°C (350°F).",
            "Cream butter and sugar until fluffy.",
            "Add eggs and vanilla extract.",
            "Combine dry ingredients and mix with milk alternately.",
            "Pour batter into a round pan and bake 30 minutes.",
            "Top with strawberries and cherries."
          ]
        };

      case "Chocolate with Strawberry Cake":
        return {
          "description":
          "A rich chocolate sponge layered with fresh strawberry frosting.",
          "ingredients": [
            "1 ¾ cups flour",
            "1 cup cocoa powder",
            "1 cup sugar",
            "2 eggs",
            "½ cup butter",
            "1 cup milk",
            "½ cup strawberries (for topping)"
          ],
          "steps": [
            "Preheat oven to 175°C (350°F).",
            "Mix flour, cocoa powder, and sugar.",
            "Add eggs, milk, and butter, and mix well.",
            "Pour into pan and bake 35 minutes.",
            "Cool and top with strawberry frosting and slices."
          ]
        };

      case "Ube with Blueberry Cake":
        return {
          "description":
          "A Filipino-inspired cake with ube flavor and blueberry toppings.",
          "ingredients": [
            "2 cups all-purpose flour",
            "1 cup sugar",
            "1 cup ube jam",
            "½ cup butter",
            "2 eggs",
            "1 cup milk",
            "1 tsp baking powder",
            "½ cup blueberries"
          ],
          "steps": [
            "Mix flour, sugar, and baking powder.",
            "Add eggs, milk, and melted butter.",
            "Stir in ube jam until smooth.",
            "Pour into pan and bake for 30 minutes.",
            "Top with blueberry jam or syrup."
          ]
        };

      case "Cookies and Cream Cake":
        return {
          "description":
          "A creamy cake with crushed cookies blended into vanilla frosting.",
          "ingredients": [
            "2 cups flour",
            "1 cup sugar",
            "1 cup butter",
            "2 eggs",
            "1 cup milk",
            "1 tsp baking powder",
            "Crushed chocolate cookies"
          ],
          "steps": [
            "Cream butter and sugar.",
            "Add eggs and vanilla extract.",
            "Mix in flour, baking powder, and milk.",
            "Fold in crushed cookies.",
            "Bake for 30 minutes at 175°C and top with cookie crumbs."
          ]
        };

    // 🍩 DONUTS
      case "Classic Chocolate with Sprinkles Donut":
        return {
          "description":
          "Soft chocolate donuts dipped in glaze and covered with colorful sprinkles.",
          "ingredients": [
            "2 cups flour",
            "1 tsp baking powder",
            "½ cup sugar",
            "2 eggs",
            "½ cup milk",
            "2 tbsp cocoa powder",
            "Oil for frying",
            "Sprinkles"
          ],
          "steps": [
            "Mix dry ingredients in a bowl.",
            "Add milk and eggs, then mix into a soft dough.",
            "Cut donut shapes and fry until golden.",
            "Dip in glaze and add sprinkles."
          ]
        };

      case "Blueberry with Sprinkles Donut":
        return {
          "description":
          "Fruity blueberry donuts topped with glaze and rainbow sprinkles.",
          "ingredients": [
            "2 cups flour",
            "½ cup sugar",
            "1 tsp baking powder",
            "½ cup blueberry puree",
            "1 egg",
            "½ cup milk",
            "Oil for frying"
          ],
          "steps": [
            "Combine ingredients and knead into a dough.",
            "Cut and fry donuts until golden.",
            "Glaze with blueberry syrup and add sprinkles."
          ]
        };

      case "Caramel Donut":
        return {
          "description": "A fluffy donut coated in rich caramel glaze.",
          "ingredients": [
            "2 cups flour",
            "1 tsp baking powder",
            "½ cup sugar",
            "2 eggs",
            "½ cup milk",
            "Caramel sauce",
            "Oil for frying"
          ],
          "steps": [
            "Prepare dough and let it rest for 30 minutes.",
            "Cut into donut rings and fry until golden.",
            "Dip warm donuts in caramel glaze."
          ]
        };

      case "Matcha with Pistachio Donut":
        return {
          "description":
          "A fragrant matcha-flavored donut topped with chopped pistachios.",
          "ingredients": [
            "2 cups flour",
            "1 tsp matcha powder",
            "½ cup sugar",
            "½ cup milk",
            "1 egg",
            "¼ cup butter",
            "Pistachio nuts"
          ],
          "steps": [
            "Mix dry ingredients, then add wet ingredients.",
            "Form dough and cut into donuts.",
            "Fry and top with matcha glaze and pistachios."
          ]
        };

    // 🍪 COOKIES
      case "Red Velvet Cookies with White Chocolate Chips":
        return {
          "description":
          "Chewy red velvet cookies filled with creamy white chocolate chips.",
          "ingredients": [
            "1 ¼ cups flour",
            "2 tbsp cocoa powder",
            "½ cup butter",
            "½ cup sugar",
            "½ cup brown sugar",
            "1 egg",
            "1 tsp vanilla",
            "Red food coloring",
            "½ cup white chocolate chips"
          ],
          "steps": [
            "Preheat oven to 180°C.",
            "Cream butter and sugars.",
            "Add egg, vanilla, and red coloring.",
            "Mix in dry ingredients and fold in chocolate chips.",
            "Bake 10–12 minutes."
          ]
        };

      case "Classic Butter Cookies":
        return {
          "description":
          "Soft, melt-in-your-mouth cookies with buttery flavor.",
          "ingredients": [
            "1 cup butter",
            "¾ cup sugar",
            "2 cups flour",
            "1 tsp vanilla extract",
            "A pinch of salt"
          ],
          "steps": [
            "Cream butter and sugar together.",
            "Add flour and vanilla extract.",
            "Form small balls and flatten slightly.",
            "Bake for 12–15 minutes at 180°C."
          ]
        };

      case "Black Cocoa Cookies with Candy Eyeballs":
        return {
          "description":
          "Fun Halloween-style cookies with dark cocoa and candy eyes.",
          "ingredients": [
            "2 cups flour",
            "½ cup black cocoa powder",
            "1 cup butter",
            "¾ cup sugar",
            "1 egg",
            "Candy eyeballs"
          ],
          "steps": [
            "Cream butter and sugar, then add egg.",
            "Mix in flour and cocoa powder.",
            "Shape into balls and press candy eyeballs on top.",
            "Bake 12–15 minutes."
          ]
        };

      case "Blueberry-Filled Cookies":
        return {
          "description":
          "Crispy cookies filled with blueberry jam for a fruity surprise.",
          "ingredients": [
            "2 cups flour",
            "½ cup butter",
            "½ cup sugar",
            "1 egg",
            "1 tsp vanilla",
            "½ cup blueberry jam"
          ],
          "steps": [
            "Mix dough ingredients and roll flat.",
            "Cut circles and add jam in the center.",
            "Seal edges and bake for 12 minutes at 180°C."
          ]
        };

    // 🧁 CUPCAKES
      case "Castel Caramel Cupcake":
        return {
          "description":
          "A moist cupcake with a sweet caramel swirl and buttery topping.",
          "ingredients": [
            "1 ½ cups flour",
            "½ cup sugar",
            "½ cup butter",
            "2 eggs",
            "½ cup milk",
            "Caramel sauce"
          ],
          "steps": [
            "Mix flour, sugar, and butter.",
            "Add eggs and milk until smooth.",
            "Pour into cups and swirl caramel on top.",
            "Bake for 18 minutes at 175°C."
          ]
        };

      case "Oreo Cupcake":
        return {
          "description":
          "A cookies-and-cream cupcake topped with crushed Oreo pieces.",
          "ingredients": [
            "1 ½ cups flour",
            "½ cup sugar",
            "½ cup butter",
            "2 eggs",
            "1 tsp vanilla",
            "½ cup milk",
            "Crushed Oreo cookies"
          ],
          "steps": [
            "Cream butter and sugar, add eggs and vanilla.",
            "Mix in flour and milk.",
            "Add crushed Oreos and bake 18–20 minutes."
          ]
        };

      case "Pastel-Themed Vanilla Cupcake":
        return {
          "description":
          "Soft vanilla cupcakes decorated with pastel frosting colors.",
          "ingredients": [
            "1 ½ cups flour",
            "1 cup sugar",
            "½ cup butter",
            "2 eggs",
            "1 tsp vanilla",
            "½ cup milk",
            "Food coloring (pastel shades)"
          ],
          "steps": [
            "Mix ingredients until smooth batter forms.",
            "Divide and color frosting in pastel tones.",
            "Bake cupcakes 20 minutes and decorate when cool."
          ]
        };

      case "Chocolate Blueberry Cupcake":
        return {
          "description":
          "Chocolate cupcakes topped with fresh blueberries and cream frosting.",
          "ingredients": [
            "1 ½ cups flour",
            "1 cup cocoa powder",
            "½ cup sugar",
            "½ cup butter",
            "2 eggs",
            "1 tsp vanilla",
            "Blueberries for topping"
          ],
          "steps": [
            "Mix dry ingredients.",
            "Add wet ingredients and whisk until smooth.",
            "Pour into cups and bake 18 minutes.",
            "Top with cream and blueberries."
          ]
        };

      default:
        return {
          "description": "A sweet and delightful dessert recipe.",
          "ingredients": ["No data available."],
          "steps": ["No data available."]
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = _getRecipeDetails(widget.title);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🔙 Back & Logo
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFE1B3),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                  ),
                  Image.asset('assets/image/logo.png', height: 50),
                ],
              ),

              const SizedBox(height: 30),

              // 🖼 Dessert image
              Center(
                child: Image.asset(widget.imagePath,
                    height: 160, fit: BoxFit.contain),
              ),

              const SizedBox(height: 25),

              // 🧁 Title
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 15),

              // ⭐ Editable Rating Stars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...List.generate(5, (index) {
                    return IconButton(
                      onPressed: () {
                        setState(() {
                          _selectedStars = index + 1;
                        });
                      },
                      icon: Icon(
                        index < _selectedStars
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                        size: 28,
                      ),
                    );
                  }),
                  const SizedBox(width: 4),
                  Text(
                    "($_totalReviews Reviews)",
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // 🔥 Info Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildInfo(Icons.local_fire_department, "180 Cal"),
                  _buildInfo(Icons.timer, "40-50 Min"),
                  _buildInfo(Icons.scale, "3 kg"),
                ],
              ),

              const SizedBox(height: 35),

              // 📝 Description
              Text(
                details["description"],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // 🍽 Ingredients
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Ingredients:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 10),
              ...List.generate(details["ingredients"].length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(left: 10, bottom: 5),
                  child: Text("• ${details["ingredients"][i]}",
                      style: const TextStyle(fontSize: 14)),
                );
              }),

              const SizedBox(height: 25),

              // 👩‍🍳 Steps
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Steps:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 10),
              ...List.generate(details["steps"].length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(left: 10, bottom: 5),
                  child: Text("${i + 1}. ${details["steps"][i]}",
                      style: const TextStyle(fontSize: 14, height: 1.5)),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for info icons
  Widget _buildInfo(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 28, color: Colors.black),
        const SizedBox(height: 6),
        Text(
          text,
          style: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.w500, fontSize: 14),
        ),
      ],
    );
  }
}
