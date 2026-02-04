import 'package:clima_flutter/services/location.dart';
import 'package:clima_flutter/services/networking.dart';

const api_key = '842644eb29d9a9ccaaf6950a3b752dba';

class WeatherModel {
  Location loc = Location();
  Networking net = Networking();
  double? latitude;
  double? longitude;
  Future<dynamic> getCityWeather(String cityName) async {
    var url = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'appid': api_key,
      'units': 'metric',
      'q': cityName,
    });
    var data = await net.getData(url);
    return data;
  }

  Future getLocationWeather() async {
    await loc.getCurrentLocation();
    latitude = loc.latitude1;
    longitude = loc.longitude1;
    print(latitude);
    print(longitude);
    var url = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'lat': loc.latitude1.toString(),
      'lon': loc.longitude1.toString(),
      'appid': api_key,
      'units': 'metric',
    });
    var data = await net.getData(url);
    return data;
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return '🌩';
    } else if (condition < 400) {
      return '🌧';
    } else if (condition < 600) {
      return '☔️';
    } else if (condition < 700) {
      return '☃️';
    } else if (condition < 800) {
      return '🌫';
    } else if (condition == 800) {
      return '☀️';
    } else if (condition <= 804) {
      return '☁️';
    } else {
      return '🤷‍';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }
}
