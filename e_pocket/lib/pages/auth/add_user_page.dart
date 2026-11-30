import 'package:e_pocket/widgets/auth_widget/app_text_field.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/profile_widgets/profile_avatar.dart';
import 'package:material_ui/material_ui.dart';

class AddUserPage extends StatefulWidget {
  static const name = "/add-user-page";
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();
  final _userTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnBoardingAppBar(showSkipButton: false),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(28, 0, 28, 83),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: .spaceBetween,
                children: [
                  ProfileAvatar(avatarSize: 80),

                  AppTextField(
                    textEditingController: _userTEController,
                    labelText: "Label TExt",
                    hintText: "Hint Text",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Input is Required!";
                      }
                      return null;
                    },
                  ),

                  ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.validate();
                    },
                    child: Text("data"),
                  ),

                  OutlinedButton(onPressed: () {}, child: Text("data")),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
