import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  final SharedPreferences prefs;

  LocalStorage(this.prefs);

  Future<void> saveSearch(String username) async {
    final list = prefs.getStringList('searches') ?? [];

    list.remove(username);
    list.insert(0, username);

    if (list.length > 5) {
      list.removeLast();
    }

    await prefs.setStringList('searches', list);
  }

  List<String> getSearches() {
    return prefs.getStringList('searches') ?? [];
  }
}