import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:real_device/real_device.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getSecurityReport returns valid report',
      (WidgetTester tester) async {
    final report = await RealDevice.instance.getSecurityReport();
    expect(report, isNotNull);
    expect(report.deviceIntegrity, isNotNull);
    expect(report.appTampering, isNotNull);
    expect(report.networkEnvironment, isNotNull);
    expect(report.biometricIdentity, isNotNull);
    expect(report.hardware, isNotNull);
  });
}
