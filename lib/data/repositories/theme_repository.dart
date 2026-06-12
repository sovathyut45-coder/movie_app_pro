import 'package:movie_app_pro/data/service,datasouce/theme_datasource.dart';

class ThemeRepository {
  final ThemeDatasource datasource = ThemeDatasource();

  bool getTheme() {
    return datasource.getTheme();
  }

  void saveTheme(bool isDarkMode) {
    return datasource.saveTheme(isDarkMode);
  }
}