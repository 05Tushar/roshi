class IntegrationStatus {
  const IntegrationStatus({
    required this.healthConnectEnabled,
    required this.geminiApiKeyConfigured,
  });

  final bool healthConnectEnabled;
  final bool geminiApiKeyConfigured;
}
