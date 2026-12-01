import 'package:mvvm_june_26/ui/screens/splash/splashview.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';

import '../services/apiservice.dart';
@StackedApp(
  routes:[
    MaterialRoute(page: Splashview,initial: true),
    // MaterialRoute(page: Loginview)
  ],
  dependencies:[
    LazySingleton(classType: Apiservice)
  ]
)
class AppSetUp{}