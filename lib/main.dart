import 'package:chop_life/presentation/providers/home_page_provider.dart';
import 'package:chop_life/presentation/providers/location_provider.dart';
import 'package:chop_life/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LocationProvider()),
          ChangeNotifierProvider(create: (_) => HomeProvider()),
        ],
          child:  const MyApp())
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'chopLife',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      fontFamily: "Poppins",
      ),
      initialRoute: AppRoutes.welcome,
      getPages: AppRoutes.routes,
     );
  }
}

