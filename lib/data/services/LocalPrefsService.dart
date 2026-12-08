import 'package:shared_preferences/shared_preferences.dart';
import '../../static/PrefsKeys.dart';

class LocalPrefsService {
  LocalPrefsService(this._prefs);

  final SharedPreferences _prefs;

  bool getHasSeenOnBoarding() {
    return _prefs.getBool(Prefskeys.hasSeenOnBoarding) ?? false;
  }

  Future<void> setHasSeenOnBoarding(bool value) async {
    await _prefs.setBool(Prefskeys.hasSeenOnBoarding, value);
  }
}
