import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lorry_carrier/routes.dart';
import 'binding/initial_bindings.dart';
import 'core/constant/app_routes.dart';
import 'core/services/services.dart';
import 'core/localization/locale_controller.dart';
import 'core/localization/my_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await asyncData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 797),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        LocaleController controller = Get.put(LocaleController());
        return GetMaterialApp(
          translations: MyLocal(),
          debugShowCheckedModeBanner: false,
          title: 'Lorry Carrier',
          locale: controller.language,
          supportedLocales: [const Locale('en', ''), const Locale('ar', '')],
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          initialRoute: AppRoutes.splashScreen,
          getPages: routes,
          initialBinding: InitialBindings(),
        );
      },
    );
  }
}
