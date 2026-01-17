import 'package:equatable/equatable.dart';

enum Flavor { dev, staging, prod }

class AppConfig extends Equatable {
  final String appName;
  final String apiBaseUrl;
  final Flavor flavor;
  final String version;
  final String buildNumber;

  const AppConfig({
    required this.appName,
    required this.apiBaseUrl,
    required this.flavor,
    required this.version,
    required this.buildNumber,
  });

  static AppConfig? _instance;

  static void setConfig({
    required String appName,
    required String apiBaseUrl,
    required Flavor flavor,
    required String version,
    required String buildNumber,
  }) {
    _instance = AppConfig(
      appName: appName,
      apiBaseUrl: apiBaseUrl,
      flavor: flavor,
      version: version,
      buildNumber: buildNumber,
    );
  }

  static AppConfig get instance {
    if (_instance == null) {
      throw Exception('AppConfig must be initialized with setConfig()');
    }
    return _instance!;
  }

  bool get isDev => flavor == Flavor.dev;
  bool get isStaging => flavor == Flavor.staging;
  bool get isProd => flavor == Flavor.prod;

  @override
  List<Object?> get props => [
    appName,
    apiBaseUrl,
    flavor,
    version,
    buildNumber,
  ];
}
