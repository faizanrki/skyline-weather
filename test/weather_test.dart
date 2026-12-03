import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:weather/main.dart';
import 'package:weather/weather_service.dart';

WeatherService fakeService({bool missing = false, bool failure = false}) => WeatherService(client: MockClient((request) async {
  if (failure) return http.Response('{}', 503);
  if (request.url.host.startsWith('geocoding')) {
    return http.Response(jsonEncode({'results': missing ? [] : [{'name':'Lahore','country':'Pakistan','latitude':31.5,'longitude':74.3}]}), 200);
  }
  return http.Response(jsonEncode({'current': {'temperature_2m':24.0,'relative_humidity_2m':65,'apparent_temperature':25.0,'weather_code':0,'wind_speed_10m':12.0,'time':'2026-12-04T12:00'}, 'daily': {'time': List.generate(7, (i) => '2026-12-0${i+1}'),'weather_code':List.filled(7,0),'temperature_2m_max':List.filled(7,28),'temperature_2m_min':List.filled(7,15)}}), 200);
}));
void main() {
  test('weather code mapping', () {
    expect(WeatherService.conditionName(0), 'Clear sky');
    expect(WeatherService.conditionName(95), 'Thunderstorm');
    expect(WeatherService.conditionName(999), 'Unknown');
  });
  test('fetch parses current weather and seven days', () async {
    final w = await fakeService().fetchWeather('Lahore');
    expect(w['city'], 'Lahore, Pakistan');
    expect(w['temperature'], 24.0);
    expect(w['days'], hasLength(7));
  });
  test('empty city rejected', () async { await expectLater(fakeService().fetchWeather(' '), throwsException); });
  test('unknown city rejected', () async { await expectLater(fakeService(missing:true).fetchWeather('Unknown'), throwsException); });
  test('server error handled', () async { await expectLater(fakeService(failure:true).fetchWeather('Lahore'), throwsException); });
  testWidgets('initial screen and empty search validation', (tester) async {
    await tester.pumpWidget(SkylineApp(service: fakeService()));
    expect(find.text('Find your forecast'), findsOneWidget);
    await tester.tap(find.byKey(const Key('search')));
    await tester.pumpAndSettle();
    expect(find.text('Enter a city name'), findsOneWidget);
  });
  testWidgets('search renders weather dashboard', (tester) async {
    await tester.pumpWidget(SkylineApp(service: fakeService()));
    await tester.tap(find.text('Lahore'));
    await tester.pumpAndSettle();
    expect(find.text('Lahore, Pakistan'), findsOneWidget);
    expect(find.text('24°'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('error is visible', (tester) async {
    await tester.pumpWidget(SkylineApp(service: fakeService(missing:true)));
    await tester.tap(find.text('Lahore'));
    await tester.pumpAndSettle();
    expect(find.text('City not found'), findsOneWidget);
  });
}
