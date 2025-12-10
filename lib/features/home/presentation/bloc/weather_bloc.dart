import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/features/home/presentation/bloc/weather_event.dart';
import 'package:weather/features/home/presentation/bloc/weather_state.dart';

import '../../domain/usecases/get_weather.dart';


class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeather getWeather;


  WeatherBloc(this.getWeather) : super(WeatherInitial()) {
    on<LoadWeatherEvent>((event, emit) async {
      emit(WeatherLoading());
      try {
        final weather = await getWeather(event.city);
        emit(WeatherLoaded(weather));
      } catch (e) {
        emit(WeatherError(e.toString()));
      }
    });
  }
}