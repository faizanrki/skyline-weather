import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final http.Client? client;
  const WeatherService({this.client});

  Future<Map<String, dynamic>> _get(Uri uri) async {
    final response = await (client == null ? http.get(uri) : client!.get(uri))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception('Weather service unavailable');
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    if (city.trim().isEmpty) throw Exception('Enter a city name');
    final search = await _get(Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': city.trim(), 'count': '1', 'language': 'en', 'format': 'json',
    }));
    final results = search['results'] as List?;
    if (results == null || results.isEmpty) throw Exception('City not found');
    final place = results.first;
    final data = await _get(Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '${place['latitude']}', 'longitude': '${place['longitude']}',
      'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'timezone': 'auto', 'forecast_days': '7', 'temperature_unit': 'celsius', 'wind_speed_unit': 'kmh',
    }));
    final current = data['current'];
    final daily = data['daily'];
    final days = <Map<String, dynamic>>[];
    for (var i = 0; i < (daily['time'] as List).length; i++) {
      days.add({'date': daily['time'][i], 'code': daily['weather_code'][i],
        'high': daily['temperature_2m_max'][i], 'low': daily['temperature_2m_min'][i]});
    }
    return {'city': [place['name'], place['country']].whereType<String>().join(', '),
      'temperature': (current['temperature_2m'] as num).toDouble(),
      'condition': conditionName(current['weather_code'] as int),
      'humidity': (current['relative_humidity_2m'] as num).toInt(),
      'wind': (current['wind_speed_10m'] as num).toDouble(), 'date': current['time'],
      'feels': current['apparent_temperature'], 'code': current['weather_code'], 'days': days};
  }

  static String conditionName(int code) {
    if (code == 0) return 'Clear sky';
    if (code == 1 || code == 2) return 'Partly cloudy';
    if (code == 3) return 'Cloudy';
    if (code == 45 || code == 48) return 'Fog';
    if (code >= 51 && code <= 57) return 'Drizzle';
    if (code >= 61 && code <= 67) return 'Rain';
    if (code >= 71 && code <= 77) return 'Snow';
    if (code >= 80 && code <= 82) return 'Rain showers';
    if (code == 85 || code == 86) return 'Snow showers';
    if (code >= 95 && code <= 99) return 'Thunderstorm';
    return 'Unknown';
  }
}
