import 'dart:convert';
import "package:http/http.dart" as http;
import '../models/weather_model.dart';


class WeatherRemoteDataSource {
  final String apiKey = "6bd7ea3d1c425f064044520aba3b0d46";


  Future<WeatherModel> getWeather(String city) async {
    final url = Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric");


    final response = await http.get(url);


    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("API Error: ${response.statusCode}");
    }
  }
}