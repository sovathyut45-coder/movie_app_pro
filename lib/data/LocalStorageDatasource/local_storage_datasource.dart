import 'package:get_storage/get_storage.dart';

class LocalStorageDatasource {
  final GetStorage box = GetStorage();

  void write(
    String key,
    dynamic value,
  ) {
    box.write(key, value);
  }

  dynamic read(
    String key,
  ) {
    return box.read(key);
  }

  void remove(
    String key,
  ) {
    box.remove(key);
  }
}