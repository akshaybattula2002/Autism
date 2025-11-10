import 'dart:convert';
import 'dart:io';
import 'package:package_info_plus/package_info_plus.dart';

import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';


class SplashScreenService {
  final NetworkApiService _networkApiService = NetworkApiService();

  // Fetch and check version from API
  Future<bool> checkVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String currentVersion = packageInfo.version;

      final response = await _networkApiService.getApi(urll: AppUrl.versionCheck);

      final data = jsonDecode(String.fromCharCodes(response));
      // String latestVersion = data['data']['version'][0]['version']; // Fixed key here
      final versionData = data['data'][0];

      String latestVersion;
      if (Platform.isAndroid) {
        latestVersion = versionData['version'];
      } else if (Platform.isIOS) {
        latestVersion = versionData['ios'];
      } else {
        throw Exception("Unsupported platform");
      }
      print('Current Version: $currentVersion, Latest Version: $latestVersion');
      return _isAppVersionLowerThan(latestVersion, currentVersion);
      // return _isAppVersionLowerThan(currentVersion, currentVersion);
    } catch (e) {
      throw Exception("Error: $e");
    }
  }


  // Helper function to compare versions
  bool _isAppVersionLowerThan(String apiVersion, String appVersion) {
    List<int> apiVersionParts = _parseVersion(apiVersion);
    List<int> appVersionParts = _parseVersion(appVersion);

    for (int i = 0; i < 3; i++) {
      if (appVersionParts[i] < apiVersionParts[i]) {
        return true;
      } else if (appVersionParts[i] > apiVersionParts[i]) {
        return false;
      }
    }
    return false;
  }

  // Helper function to parse version strings into integer components
  List<int> _parseVersion(String version) {
    List<String> parts = version.split('.');
    return parts.map((e) => int.tryParse(e) ?? 0).toList();
  }
}
