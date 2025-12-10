import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/features/home/presentation/pages/saved_locations_page.dart';
import 'features/home/data/datasources/weather_remote.dart';
import 'features/home/data/repositories/weather_repository_impl.dart';
import 'features/home/domain/usecases/get_weather.dart';
import 'features/home/presentation/bloc/weather_bloc.dart';
import 'features/home/presentation/pages/weather_page.dart';


void main() {
  final remote = WeatherRemoteDataSource();
  final repository = WeatherRepositoryImpl(remote);
  final getWeather = GetWeather(repository);


  runApp(MyApp(getWeather: getWeather));
}


class MyApp extends StatelessWidget {
  final GetWeather getWeather;
  const MyApp({super.key, required this.getWeather});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => WeatherBloc(getWeather),
        child: WeatherPage(),
      ),
    );
  }
}



