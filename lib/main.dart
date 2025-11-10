import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

void main() async{
  await dotenv.load(fileName: ".env");

  runApp(
    DevicePreview(
      enabled: !bool.fromEnvironment('dart.vm.product'), // Set to false in production
      builder: (context) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
          fontFamily: 'Montserrat',
          useMaterial3: true,
        ),
        title: "Autism App",
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    ),
  );
}
