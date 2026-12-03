import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  static const name = "/home-page";
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("home_page")));
  }
}
