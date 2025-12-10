abstract class WeatherEvent {}


class LoadWeatherEvent extends WeatherEvent {
  final String city;
  LoadWeatherEvent(this.city);
}