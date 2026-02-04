import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:clima_flutter/screens/location_screen.dart';
import 'package:clima_flutter/services/weather.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  String? errorMessage;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getLocationData();
  }

  void getLocationData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      WeatherModel wm = WeatherModel();

      var wdata = await wm.getLocationWeather().timeout(
        const Duration(seconds: 20),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return LocationScreen(locationweather: wdata);
          },
        ),
      );
    } on TimeoutException {
      setState(() {
        isLoading = false;
        errorMessage = 'Location request timed out. Please try again.';
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Unable to fetch weather data.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: isLoading
            ? SpinKitPouringHourGlass(color: Colors.white, size: 100.0)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    errorMessage ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: getLocationData,
                    child: Text('Retry'),
                  ),
                ],
              ),
      ),
    );
  }
}
