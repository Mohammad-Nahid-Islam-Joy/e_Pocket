import 'package:material_ui/material_ui.dart';

class AddUserPage extends StatefulWidget {
  static const name = "/add-user-page";
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("add-user-page")));
  }
}
