import 'package:movie_app_pro/data/LocalStorageDatasource/local_storage_datasource.dart';

class ThemeDatasource {
  final LocalStorageDatasource localStorage = LocalStorageDatasource();
  static const String key = 'theme_mode';

  bool getTheme() {
    return localStorage.read(key) ?? false;
  }

  void saveTheme(bool isDarkMode) {
    localStorage.write(key, isDarkMode);
  }
}