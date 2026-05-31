import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';

void main() {
  test('normalizeAnalyticsParameters converts bool values to numbers', () {
    final normalized = normalizeAnalyticsParameters({
      'urgente': true,
      'has_uid': false,
      'tipo': 'alerta',
      'count': 3,
      'nullable': null,
    });

    expect(normalized, {
      'urgente': 1,
      'has_uid': 0,
      'tipo': 'alerta',
      'count': 3,
    });
  });
}