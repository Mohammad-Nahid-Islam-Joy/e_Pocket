import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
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
                  Container(
                    padding: EdgeInsets.all(0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: CircleAvatar(
                      backgroundColor: AppColors.soft,
                      radius: 80,
                      child: Icon(
                        Icons.person_outline,
                        size: 80,
                        color: AppColors.ink,
                      ),
                    ),
                  ),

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
