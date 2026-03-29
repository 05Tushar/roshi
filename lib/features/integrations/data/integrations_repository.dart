import '../domain/integration_status.dart';

abstract class IntegrationsRepository {
  Future<IntegrationStatus> readStatus();
}
