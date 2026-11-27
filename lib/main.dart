import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:bot_toast/bot_toast.dart';
import '/l10n/localizations.dart';
import '/core/core.dart';
import 'test_page.dart';

import '/13getx/storage_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 开启布局边框
  // debugPaintSizeEnabled = true;
  await pathInit();

  // await Get.putAsync(() => AppDefaults().init());
  // await Get.putAsync(() => UserDefaults().init());
  await Get.putAsync(() => AppOptions().init(""));

  // runApp(MyApp());
  runApp(GetApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
      title: 'Flutter Camp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red, brightness: Brightness.light),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
      ),
      themeMode: ThemeMode.light,
      // builder: BotToastInit(),
      // navigatorObservers: [BotToastNavigatorObserver()],
      home: RootPage(),
    );
    // return MaterialApp.router(routerConfig: router);
  }
}

class GetApp extends StatelessWidget {
  const GetApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: RootPage());
  }
}

class RootPage extends StatelessWidget {
  const RootPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Root')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => TestPage())),
        child: Icon(Icons.run_circle),
      ),
      body: Text('--'),
    );
  }
}
