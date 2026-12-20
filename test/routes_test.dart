import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/presentation/routes.dart';

void main() {
  testWidgets('all named app screens have routes', (tester) async {
    const routes = [
      AppRoutes.startup,
      AppRoutes.splash,
      AppRoutes.onboarding,
      AppRoutes.firebaseSetup,
      AppRoutes.auth,
      AppRoutes.home,
      AppRoutes.dashboard,
      AppRoutes.medicines,
      AppRoutes.addMedicine,
      AppRoutes.history,
      AppRoutes.profile,
      AppRoutes.batteryHelp,
      AppRoutes.statistics,
    ];
    for (final name in routes) {
      expect(AppRoutes.onGenerateRoute(RouteSettings(name: name)), isNotNull);
    }

    final medicine = Medicine(
      id: 'medicine-1',
      name: 'Example',
      dosage: '1 tablet',
      type: 'Tablet',
      frequency: 'Once daily',
      stock: 1,
      times: const ['08:30 AM'],
    );
    expect(
      AppRoutes.onGenerateRoute(
        RouteSettings(name: AppRoutes.editMedicine, arguments: medicine),
      ),
      isNotNull,
    );
    expect(
      AppRoutes.onGenerateRoute(
        RouteSettings(name: AppRoutes.medicineDetails, arguments: medicine),
      ),
      isNotNull,
    );
    expect(
      AppRoutes.onGenerateRoute(RouteSettings(name: AppRoutes.editMedicine)),
      isNull,
    );
  });
}
