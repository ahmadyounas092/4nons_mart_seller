import 'package:firebase_core/firebase_core.dart';
import 'package:sellerside_mart_app/constants/exports.dart';
import 'package:sellerside_mart_app/firebase/firebase_constants.dart';
import 'package:sellerside_mart_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  Get.lazyPut(()=> AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appname,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent
        )
      ),
      getPages: [
        GetPage(name: '/LoginScreen', page: () => const LoginScreen(),),
        GetPage(name: '/Dashboard', page: () => const Dashboard(),),
      ],
      home: auth.currentUser != null ? const Dashboard() : const LoginScreen(),
    );
  }
}
