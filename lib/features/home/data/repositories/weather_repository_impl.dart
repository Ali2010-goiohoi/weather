import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remote;
  WeatherRepositoryImpl(this.remote);

  @override
  Future<WeatherEntity> getWeather(String cityName) async {
    try {
      return await remote.getWeather(cityName);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
