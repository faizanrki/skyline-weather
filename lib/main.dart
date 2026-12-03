import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'weather_service.dart';
import 'history_screen.dart';

const ink = Color(0xff101e38);
const panel = Color(0xff203653);
const accent = Color(0xff9ce4ff);

void main() => runApp(const SkylineApp());

class SkylineApp extends StatelessWidget {
  final WeatherService service;
  const SkylineApp({super.key, this.service = const WeatherService()});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false, title: 'Skyline Weather',
    theme: ThemeData(useMaterial3: true, brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: accent, brightness: Brightness.dark),
      scaffoldBackgroundColor: ink), home: WeatherScreen(service: service));
}

IconData weatherIcon(int code) {
  if (code == 0) return Icons.wb_sunny_rounded;
  if (code <= 2) return Icons.wb_cloudy_outlined;
  if (code >= 95) return Icons.thunderstorm_rounded;
  if ((code >= 71 && code <= 77) || code == 85 || code == 86) return Icons.ac_unit;
  if (code >= 51) return Icons.water_drop_outlined;
  return Icons.cloud_rounded;
}
String degree(dynamic value) => '${(value as num).round()}°';

class WeatherScreen extends StatefulWidget {
  final WeatherService service;
  const WeatherScreen({super.key, required this.service});
  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}
class _WeatherScreenState extends State<WeatherScreen> {
  final controller = TextEditingController();
  Map<String, dynamic>? weather;
  bool loading = false, saving = false, saved = false;
  String error = '';
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  Future<void> search([String? city]) async {
    if (loading || saving) return;
    final name = (city ?? controller.text).trim();
    if (name.isEmpty) { setState(() => error = 'Enter a city name'); return; }
    controller.text = name;
    FocusScope.of(context).unfocus();
    setState(() { loading = true; error = ''; weather = null; saved = false; });
    try {
      final result = await widget.service.fetchWeather(name);
      if (mounted) setState(() => weather = result);
    } catch (e) {
      if (mounted) setState(() => error = '$e'.replaceFirst('Exception: ', ''));
    } finally { if (mounted) setState(() => loading = false); }
  }
  Future<void> save() async {
    if (weather == null || saving || saved) return;
    setState(() => saving = true);
    try {
      final row = <String, dynamic>{};
      for (final key in ['city','temperature','condition','humidity','wind','date']) {
        row[key] = weather![key];
      }
      await DatabaseHelper.insertWeather(row);
      if (mounted) setState(() => saved = true);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Weather saved for offline viewing')));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not save weather')));
    } finally { if (mounted) setState(() => saving = false); }
  }
  Widget tile(IconData icon, String label, String value) => Container(
    padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: accent),
      const SizedBox(height: 12), Text(label, style: const TextStyle(color: Colors.white70)),
      const SizedBox(height: 4), Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold))]));
  @override
  Widget build(BuildContext context) {
    final w = weather;
    return Scaffold(
      appBar: AppBar(backgroundColor: ink, title: const Text('Skyline', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(tooltip: 'Saved history', onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())), icon: const Icon(Icons.bookmark_outline)), const SizedBox(width: 8)]),
      body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 650), child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [
          const Text('Your world, at a glance.', style: TextStyle(color: Colors.white70)), const SizedBox(height: 18),
          TextField(key: const Key('city'), controller: controller, textInputAction: TextInputAction.search,
            onSubmitted: (_) => search(), decoration: InputDecoration(hintText: 'Search a city', filled: true, fillColor: panel,
              prefixIcon: const Icon(Icons.location_on_outlined), suffixIcon: IconButton(key: const Key('search'), tooltip: 'Search', onPressed: loading || saving ? null : () => search(), icon: const Icon(Icons.search)),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none))),
          const SizedBox(height: 12),
          Wrap(spacing: 8, children: ['Lahore','London','Dubai'].map((city) => ActionChip(label: Text(city), onPressed: loading || saving ? null : () => search(city))).toList()),
          const SizedBox(height: 16),
          if (loading) const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator())),
          if (error.isNotEmpty) Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: Text(error, style: const TextStyle(color: Colors.orangeAccent))),
          if (w == null && !loading && error.isEmpty) ...[const SizedBox(height: 40), const Icon(Icons.cloud_queue, size: 90, color: accent), const SizedBox(height: 16), const Center(child: Text('Find your forecast', style: TextStyle(fontSize: 24))), const Center(child: Text('Search a city to see live weather.'))],
          if (w != null) ...[
            Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), gradient: const LinearGradient(colors: [Color(0xff355b95), Color(0xff173b63)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              child: Column(children: [const Text('CURRENT WEATHER', style: TextStyle(letterSpacing: 2, fontSize: 11, color: accent)), const SizedBox(height: 12), Text('${w['city']}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
                const SizedBox(height: 14), Icon(weatherIcon(w['code'] as int), size: 78, color: w['code'] == 0 ? Colors.amberAccent : accent),
                Text(degree(w['temperature']), style: const TextStyle(fontSize: 76, fontWeight: FontWeight.w300, height: 1.1)),
                Text('${w['condition']}', style: const TextStyle(fontSize: 19)), const SizedBox(height: 8), Text('Local observation: ${w['date']}'.replaceFirst('T', ' '), style: const TextStyle(fontSize: 12, color: Colors.white70))])),
            const SizedBox(height: 16), Row(children: [Expanded(child: tile(Icons.water_drop_outlined, 'Humidity', '${w['humidity']}%')), const SizedBox(width: 12), Expanded(child: tile(Icons.air, 'Wind', '${w['wind']} km/h'))]),
            const SizedBox(height: 12), tile(Icons.thermostat, 'Feels like', '${degree(w['feels'])}C'),
            const SizedBox(height: 24), const Text('7-day forecast', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
            Container(decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20)), child: Column(children: [for (final day in w['days'] as List) ListTile(
              leading: Icon(weatherIcon(day['code'] as int), color: accent), title: Text('${day['date']}'), subtitle: Text(WeatherService.conditionName(day['code'] as int)), trailing: Text('${degree(day['low'])} / ${degree(day['high'])}', style: const TextStyle(fontWeight: FontWeight.bold)))])),
            const SizedBox(height: 20), FilledButton.icon(key: const Key('save'), onPressed: saved || saving ? null : save, icon: Icon(saved ? Icons.check : Icons.bookmark_add_outlined), label: Text(saved ? 'Saved' : saving ? 'Saving…' : 'Save weather')),
          ], const SizedBox(height: 16), const Center(child: Text('Weather data by Open-Meteo', style: TextStyle(color: Colors.white54, fontSize: 12))),
        ])))));
  }
}
