import 'package:material_ui/material_ui.dart';

class AboutPage extends StatelessWidget {
  static const name = "/about-page";
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About")),
      body: Center(child: Text("about page")),
    );
  }
}
