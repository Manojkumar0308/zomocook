import 'package:shared_preferences/shared_preferences.dart';
class SharePreference {
  static late final SharedPreferences _preferences;
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  /// Storage keys
  static const _userId = 'userId';
  static const _candidateId = 'candidateId';
  static const _token = 'token';
  static const _deviceId = 'deviceId';
  static const _recommendedCount = 'recommendedCount';
  static const _allJobCount = 'allJobCount';
  static const _saveJobCount = 'saveJobCount';
  static const _stateId = 'stateId';


  //UserId
  static String get getUserId => _preferences.getString(_userId) ?? '';
  static set setUserId(String value) => _preferences.setString(_userId, value);
  //CandidateId
  static String get getCandidateId => _preferences.getString(_candidateId) ?? '';
  static set setCandidateId(String value) => _preferences.setString(_candidateId, value);
  //!token
  static String get getToken => _preferences.getString(_token) ?? '';
  static set setToken(String value) => _preferences.setString(_token, value);
  //!device id
  static String get getDeviceId => _preferences.getString(_deviceId) ?? '';
  static set setDeviceId(String value) => _preferences.setString(_deviceId, value);
  //!Recommended Count
  static String get getRecommendedCount => _preferences.getString(_recommendedCount) ?? '';
  static set setRecommendedCount(String value) => _preferences.setString(_recommendedCount, value);
  //!All Job Count
  static String get getAllJobCount => _preferences.getString(_allJobCount) ?? '';
  static set setAllJobCount(String value) => _preferences.setString(_allJobCount, value);
  //!Saved Job Count
  static String get getSavedJobCount => _preferences.getString(_saveJobCount) ?? '';
  static set setSavedJobCount(String value) => _preferences.setString(_saveJobCount, value);
  //!State ID
  static String get getStateId => _preferences.getString(_stateId) ?? '';
  static set setStateId(String value) => _preferences.setString(_stateId, value);
  //Delete All
  static Future<bool> deleteAll() => _preferences.clear();

  static Future<void> logOut() async {
    await _preferences.setString(_userId, '');
    await _preferences.setString(_candidateId, '');
    await _preferences.setString(_token, '');
    await _preferences.setString(_recommendedCount, '');
    await _preferences.setString(_allJobCount, '');
    await _preferences.setString(_saveJobCount, '');
    await _preferences.setString(_stateId, '');

  }
}
