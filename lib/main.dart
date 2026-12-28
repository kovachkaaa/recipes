import 'package:material_ui/material_ui.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'screens/details.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red)),
      initialRoute: "/",
      routes: {
        "/": (context) => const HomePage(),
        "/meals": (context) => const MealsPage(),
        "/details": (context) => const DetailsPage(),
      },
    );
  }
}
