import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mvvm_june_26/app/app.locator.dart';
import 'package:mvvm_june_26/app/app.router.dart';
import 'package:mvvm_june_26/constants/app_colors.dart';
import 'package:mvvm_june_26/constants/app_strings.dart';
import 'package:mvvm_june_26/ui/tools/screen_size.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

Future<void> main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Palette.scaffoldBackgroundColor,
      ),
      title: AppStrings.appName,
      builder: (context, child) {
        ScreenSize.init(context);
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(1)),
          child: child!,
        );
      },
      navigatorKey: StackedService.navigatorKey,
       onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorObservers: [
        StackedService.routeObserver
      ],
    );
  }
}
