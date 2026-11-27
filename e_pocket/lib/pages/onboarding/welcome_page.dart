import 'package:material_ui/material_ui.dart';

class WelcomePage extends StatefulWidget {
  static const name = "/welcome-page";
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Welcome Page")));
  }
}
