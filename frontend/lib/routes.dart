import 'package:employee_record_system/screens/addEmployeePage.dart';
import 'package:employee_record_system/screens/employeeRecordPage.dart';
import 'package:employee_record_system/screens/homePage.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class Routes {
  static final GoRouter goRouter = GoRouter(
    routes: [
      GoRoute(
        path: "/",
        builder: (BuildContext context, GoRouterState state) {
          return HomePage();
        },
        routes: <RouteBase>[
          GoRoute(
            path: "newEmployee",
            builder: (BuildContext context, GoRouterState state) {
              return AddEmployeePage();
            },
          ),
          GoRoute(
            path: "employeeRecords",
            builder: (BuildContext context, GoRouterState state) {
              return EmployeeRecordPage();
            },
          ),
        ],
      ),
    ],
  );
}
