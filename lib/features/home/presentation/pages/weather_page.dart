import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weather/features/home/presentation/pages/saved_locations_page.dart';
import '../../../../core/utils/app_svg_icons.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherBloc>().add(LoadWeatherEvent("Paris"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(
              AppSvgs.paris,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocBuilder<WeatherBloc, WeatherState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is WeatherLoaded) {
                    final w = state.weather;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  AppSvgs.location,
                                  width: 31,
                                  height: 31,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  w.cityName,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: SvgPicture.asset(
                                AppSvgs.menu,
                                width: 32,
                                height: 32,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SavedLocationsPage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        SizedBox(height: 15),
                        Text(
                          "June 10",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 4),
                        Text(
                          "Updated as of 10:14 PM GMT-4",
                          style: TextStyle(color: Colors.white70),
                        ),

                        SizedBox(height: 25),

                        Image.network(
                          "https://openweathermap.org/img/wn/${w.icon}@4x.png",
                          width: 120,
                        ),

                        Text(
                          w.description,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        Text(
                          "${w.temp.toStringAsFixed(0)}°C",
                          style: TextStyle(
                            fontSize: 70,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 15),

                        Container(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  Icon(Icons.water_drop_outlined, color: Colors.white),
                                  SizedBox(height: 6),
                                  Text("HUMIDITY", style: TextStyle(color: Colors.white)),
                                  Text("${w.humidity}%", style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(Icons.air_outlined, color: Colors.white),
                                  SizedBox(height: 6),
                                  Text("WIND", style: TextStyle(color: Colors.white)),
                                  Text("${w.wind} km/h", style: TextStyle(color: Colors.white)),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(Icons.device_thermostat, color: Colors.white),
                                  SizedBox(height: 6),
                                  Text("FEELS LIKE", style: TextStyle(color: Colors.white)),
                                  Text("${w.temp}°", style: TextStyle(color: Colors.white)),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 20),

                        Container(
                          height: 185,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(0xFF535353).withOpacity(0.4),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              forecastCard("Wed", "22°", "5-10km/h" ,AppSvgs.sun),
                              forecastCard("Thu", "25°", "1-5km/h",AppSvgs.sun2),
                              forecastCard("Fri", "23°", "1-5km/h",AppSvgs.sun3),
                              forecastCard("Sat", "19°", "1-5km/h",AppSvgs.sun4),
                            ],
                          ),
                        )
                      ],
                    );
                  } else if (state is WeatherError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  return Center(child: Text("Loading..."));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget forecastCard(String day, String temp, String wide, String iconPath) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(day, style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
        SvgPicture.asset(
          iconPath,
          width: 56,
          height: 75,

        ),
        Text(temp, style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700,fontSize: 19),),
        Text(wide, style:  TextStyle(color: Colors.white, fontWeight: FontWeight.w400),)
      ],
    );
  }

}
