import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart' as di;
import 'presentation/pages/demo_home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await di.init();
  ErrorWidget.builder = (details) => Scaffold(
    body: Center(
      child: Text('Something went wrong: ${details.exceptionAsString()}'),
    ),
  );
  runApp(const StudentManagementApp());
}

/// Root widget configuring routing, theme, and dependency injection.
class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppConstants.routeHome,
      onGenerateRoute: _onGenerateRoute,
    );
  }
}

Route<dynamic> _onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppConstants.routeHome:
    case AppConstants.routeDemo:
      return MaterialPageRoute<void>(builder: (_) => const DemoHomePage());
    case AppConstants.routeSplash:
    default:
      return MaterialPageRoute<void>(builder: (_) => const DemoHomePage());
  }
}

/// Simple Bloc observer to log state transitions.
class AppBlocObserver extends BlocObserver {
  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    // ignore: avoid_print
    print('Bloc transition: ${bloc.runtimeType} => $transition');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    // ignore: avoid_print
    print('Bloc error: ${bloc.runtimeType} => $error');
    super.onError(bloc, error, stackTrace);
  }
}
