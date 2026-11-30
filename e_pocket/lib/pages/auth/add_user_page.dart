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

                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "data",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      SizedBox(height: 7),

                      TextFormField(
                        controller: _userTEController,

                        decoration: InputDecoration(
                          hintText: "Text",
                          hintStyle: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(fontSize: 14),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is Required!";
                          }
                          return null;
                        },
                      ),
                    ],
                  ),

                  ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.validate();
                    },
                    child: Text("data"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
