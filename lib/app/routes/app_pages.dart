import 'package:get/get.dart';

import '../modules/auth/views/auth_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import '../modules/medicine/views/medicine_view.dart';
import '../modules/prescription/views/prescription_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = <GetPage>[
    GetPage(name: Routes.AUTH, page: () => const AuthView()),
    GetPage(name: Routes.HOME, page: () => const HomeView()),
    GetPage(name: Routes.DASHBOARD, page: () => const DashboardView()),
    GetPage(name: Routes.MEDICINE, page: () => const MedicineView()),
    GetPage(name: Routes.PRESCRIPTION, page: () => const PrescriptionView()),
  ];
}
