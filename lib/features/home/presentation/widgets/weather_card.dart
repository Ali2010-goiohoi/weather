import 'package:flutter/material.dart';

class WeatherCard extends StatelessWidget {
  final String city;
  final String description;
  final double temp;
  final String icon;
  final int humidity;
  final double wind;

  const WeatherCard({
    super.key,
    required this.city,
    required this.description,
    required this.temp,
    required this.icon,
    required this.humidity,
    required this.wind,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Humidity ${humidity}%",
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                "Wind ${wind}km/h",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
          Column(
            children: [
              Row(
                children: [
                  Image.network(
                    "https://openweathermap.org/img/wn/$icon@2x.png",
                    width: 40,
                  ),
                ],
              ),
              SizedBox(height: 5),
              Text(
                "${temp.toStringAsFixed(0)}°C",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
