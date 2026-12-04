/// Application environment configuration sourced from compile-time
/// `--dart-define` / `--dart-define-from-file` variables.
///
/// Never commit production secrets or API keys to source control.
abstract final class EnvConfig {
  /// Current environment name (e.g. `dev`, `staging`, `prod`).
  static const String environment = String.fromEnvironment(
    'ENV',
    defaultValue: 'dev',
  );

  /// Base URL for backend API requests.
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  /// Enables verbose network logging when running in non-production builds.
  static const bool enableNetworkLogs = bool.fromEnvironment(
    'ENABLE_NETWORK_LOGS',
    defaultValue: true,
  );

  static bool get isProduction => environment == 'prod';
}
