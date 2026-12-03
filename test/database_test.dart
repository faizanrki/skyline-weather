import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:weather/database_helper.dart';
void main() {
  setUpAll(() { sqfliteFfiInit(); sqflite.databaseFactory = databaseFactoryFfi; });
  setUp(() { DatabaseHelper.testPath = inMemoryDatabasePath; });
  tearDown(() async { await DatabaseHelper.close(); DatabaseHelper.testPath = null; });
  test('SQLite create, read, update and delete', () async {
    final id = await DatabaseHelper.insertWeather({'city':'Lahore','temperature':24.0,'condition':'Clear sky','humidity':65,'wind':12.0,'date':'2026-12-04T12:00'});
    expect(id, greaterThan(0));
    expect((await DatabaseHelper.getWeather()).single['city'], 'Lahore');
    expect(await DatabaseHelper.updateCity(id,'Lahore home'),1);
    expect((await DatabaseHelper.getWeather()).single['city'],'Lahore home');
    expect(await DatabaseHelper.deleteWeather(id),1);
    expect(await DatabaseHelper.getWeather(),isEmpty);
  });
}
