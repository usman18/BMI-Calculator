import 'package:material_ui/material_ui.dart';
import 'pages/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
        primaryColor: Colors.white,
        scaffoldBackgroundColor: const Color(0xffF8F8FE),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.white,
          onPrimary: Colors.black87,
          secondary: const Color(0xff5F47E1),
          onSecondary: Colors.white,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const Home()
    );
  }
}
