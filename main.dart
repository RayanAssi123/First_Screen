import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SimpleWeatherPage(),
    );
  }
}

class SimpleWeatherPage extends StatefulWidget {
  const SimpleWeatherPage({super.key});

  @override
  State<SimpleWeatherPage> createState() => _SimpleWeatherPageState();
}

class _SimpleWeatherPageState extends State<SimpleWeatherPage> {
  int pageNumber = 0;

  void changeWeather() {
    setState(() {
      if (pageNumber == 0) {
        pageNumber = 1;
      } else if (pageNumber == 1) {
        pageNumber = 2;
      } else {
        pageNumber = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Color cardColor;
    String weatherText;
    IconData weatherIcon;
    Color iconColor;
    String temperature;
    String location;
    String windSpeed;
    String humidityValue;
    String pressureValue;

    if (pageNumber == 0) {
      cardColor = const Color(0xFFFCEB9C);
      weatherText = "Sunny";
      weatherIcon = Icons.wb_sunny_rounded;
      iconColor = Colors.orange;
      temperature = "19";
      location = "Athens, Greece";
      windSpeed = "N 8 mph";
      humidityValue = "52%";
      pressureValue = "30.33 in";
    } else if (pageNumber == 1) {
      cardColor = const Color(0xFFD2E3FC);
      weatherText = "Cloudy";
      weatherIcon = Icons.cloud_rounded;
      iconColor = Colors.blueGrey;
      temperature = "12";
      location = "London,United kingdom";
      windSpeed = "SW 14 mph";
      humidityValue = "80%";
      pressureValue = "30.19 in";
    } else {
      cardColor = const Color(0xFFB4C6CD);
      weatherText = "Rainy";
      weatherIcon = Icons.thunderstorm_rounded;
      iconColor = Colors.blue;
      temperature = "8";
      location = "Berlin, Germany";
      windSpeed = "W21 mph";
      humidityValue = "95%";
      pressureValue = "30.42 in";
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 247, 247),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),

          child: GestureDetector(
            onTap: changeWeather,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 320),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      color: cardColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30.0,
                        vertical: 40.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(weatherIcon, color: iconColor, size: 80),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                weatherText,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                '$temperature°',
                                style: const TextStyle(
                                  fontSize: 68,
                                  fontWeight: FontWeight.w300,
                                  height: 1.0,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                location,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(24.0),
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Wind',
                                style: TextStyle(
                                  color: Colors.black38,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                windSpeed,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Humidity',
                                style: TextStyle(
                                  color: Colors.black38,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                humidityValue,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Pressure',
                                style: TextStyle(
                                  color: Colors.black38,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                pressureValue,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
