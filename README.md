# Clima Flutter 🌦️

A weather application built using Flutter that displays real-time weather data based on the user’s current location or a searched city.

This project was originally built as part of a Flutter learning course and has been extended independently with additional features and improvements.

## Features
- Fetches current weather using the OpenWeather API
- Uses device location to show local weather
- Allows searching weather by city name
- Displays temperature, weather condition icon, and message
- Handles network and location failures 
- Retry mechanism on errors
- Timeout handling for location requests

## Tech Stack
- Flutter
- Dart
- OpenWeather REST API
- Location services

## Improvements Made Beyond the Course
- Added proper error handling for network and location failures
- Implemented timeout logic to prevent infinite loading
- Added retry option for failed API calls
- Defensive parsing of API responses to avoid runtime crashes

## Notes
This project was built for learning purposes and focuses on writing clean, understandable, and maintainable code rather than advanced UI polish.
