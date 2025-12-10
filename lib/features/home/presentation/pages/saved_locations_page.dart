import 'package:flutter/material.dart';
import '../widgets/weather_card.dart';

class SavedLocationsPage extends StatefulWidget {
  const SavedLocationsPage({super.key});

  @override
  State<SavedLocationsPage> createState() => _SavedLocationsPageState();
}

class _SavedLocationsPageState extends State<SavedLocationsPage> {
  List<Map<String, dynamic>> savedCities = [];

  void searchCityDialog() {
    TextEditingController cityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Search City"),
          content: TextField(
            controller: cityController,
            decoration: InputDecoration(
              hintText: "Enter city name",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            ),
            TextButton(
              onPressed: () {
                if (cityController.text.isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${cityController.text} topildi "),
                    ),
                  );
                }
                Navigator.pop(context);
              },
              child: Text("Search"),
            )
          ],
        );
      },
    );
  }
  void addCityDialog() {
    TextEditingController cityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add City"),
          content: TextField(
            controller: cityController,
            decoration: InputDecoration(
              hintText: "Enter city name",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (cityController.text.isNotEmpty) {
                  setState(() {
                    savedCities.add({
                      "city": cityController.text,
                      "description": "Sunny",
                      "temp": 30,
                      "icon": "01d",
                      "humidity": 50,
                      "wind": 10,
                    });
                  });
                }
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3E1F92), Color(0xFF1B154B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Saved Locations",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: searchCityDialog,
                  child: Icon(Icons.search, color: Colors.white, size: 28),
                ),
              ],
            ),

            SizedBox(height: 20),
            Expanded(
              child: savedCities.isEmpty
                  ? Center(
                child: Text(
                  "No saved cities",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
              )
                  : ListView.builder(
                itemCount: savedCities.length,
                itemBuilder: (context, index) {
                  final city = savedCities[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: WeatherCard(
                      city: city["city"],
                      description: city["description"],
                      temp: (city["temp"] as num).toDouble(),
                      icon: city["icon"],
                      humidity: city["humidity"],
                      wind: (city["wind"] as num).toDouble(),
                    ),
                  );
                },
              ),
            ),
            GestureDetector(
              onTap: addCityDialog,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  "Add new",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
