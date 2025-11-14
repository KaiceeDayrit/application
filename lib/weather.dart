import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'weather_service.dart';
import 'weather_model.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  Weather? _weather;
  String _cityName = "Bamban";
  String? _errorMessage;
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadWeather(_cityName);
  }

  Future<void> _loadWeather(String city) async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final weather = await _weatherService.fetchWeather(city);
      setState(() {
        _weather = weather;
        _cityName = city;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = "City not found or failed to load weather.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F3FB),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage != null
            ? _buildError()
            : _buildWeatherContent(),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => _loadWeather(_cityName),
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherContent() {
    final String currentDate =
    DateFormat('EEEE, dd MMMM').format(DateTime.now());

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            // 🔍 SEARCH BAR
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: "Search location....",
                        hintStyle: TextStyle(color: Colors.black54, fontSize: 16),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                      ),
                      onSubmitted: (value) {
                        if (value.isNotEmpty) _loadWeather(value);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    if (_searchController.text.isNotEmpty) {
                      _loadWeather(_searchController.text);
                    }
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFDEAA),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.search, color: Colors.black),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 🌤 WEATHER CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF1FFB9),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on, size: 20),
                      Text(
                        _weather!.cityName,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Image.network(
                    'https://openweathermap.org/img/wn/${_weather!.icon}@2x.png',
                    height: 80,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.error, size: 40),
                    loadingBuilder: (context, child, progress) {
                      return progress == null
                          ? child
                          : const CircularProgressIndicator();
                    },
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${_weather!.temperature.toStringAsFixed(0)}°",
                    style: const TextStyle(
                        fontSize: 80, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _weather!.description.isNotEmpty
                        ? '${_weather!.description[0].toUpperCase()}${_weather!.description.substring(1)}'
                        : '',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    currentDate,
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  const Divider(thickness: 0.5, indent: 20, endIndent: 20),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildWeatherInfo(
                          Icons.air, '${_weather!.windSpeed} km/h', 'Wind'),
                      _buildWeatherInfo(
                          Icons.water_drop, '${_weather!.humidity}%', 'Humidity'),
                      _buildWeatherInfo(Icons.wb_sunny,
                          '${(_weather!.cloudiness ?? 0)}%', 'Chance of sun'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🍰 RECIPE CARD
            _buildRecipeCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherInfo(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 13)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildRecipeCard() {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE1B3),
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.cake, color: Colors.brown, size: 22),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Quick Sunny-Day Cake Recipe: Lemon Vanilla Cake",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            "Ingredients:",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          SizedBox(height: 5),
          Text(
            "• 1 ½ cups all-purpose flour\n"
                "• 1 cup sugar\n"
                "• ½ cup butter (room temp)\n"
                "• 2 eggs\n"
                "• ½ cup milk\n"
                "• 1 tsp vanilla extract\n"
                "• Zest of 1 lemon\n"
                "• 1 tsp baking powder\n"
                "• Pinch of salt",
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
          SizedBox(height: 10),
          Text(
            "Steps:",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          SizedBox(height: 5),
          Text(
            "1. Preheat oven to 175°C (350°F). Grease and flour your cake pan.\n"
                "2. Cream butter and sugar until fluffy.\n"
                "3. Add eggs one at a time. Mix in vanilla and lemon zest.\n"
                "4. In a separate bowl, mix flour, baking powder, and salt.\n"
                "5. Gradually add dry ingredients and milk alternately.\n"
                "6. Pour into pan and bake for 25–30 minutes. Let cool.\n"
                "7. Top with powdered sugar or lemon glaze.",
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}
