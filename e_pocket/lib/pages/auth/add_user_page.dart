import 'package:e_pocket/pages/auth/add_first_wallet_page.dart';
import 'package:e_pocket/widgets/auth_widget/app_text_field.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/profile_widgets/profile_avatar.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AddUserPage extends StatefulWidget {
  static const name = "/add-user-page";
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameTEController = TextEditingController();
  final _emailTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },

      child: Scaffold(
        appBar: OnBoardingAppBar(showSkipButton: false),

        body: SafeArea(
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context)
                .copyWith(overscroll: false, scrollbars: false),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(
                parent: NeverScrollableScrollPhysics(),
              ),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 24, 28, 40),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,

                  child: Column(
                    children: [
                      const SizedBox(height: 32),

                      ProfileAvatar(avatarSize: 80),

                      const SizedBox(height: 32),

                      Column(
                        children: [
                          Text(
                            "Let's Get to Know You!",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            "Set up your profile to personalize your expense\ntracking experience.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(fontSize: 15),
                          ),
                        ],
                      ),

                      const SizedBox(height: 36),

                      Column(
                        children: [
                          SizedBox(
                            height: 105,
                            child: AppTextField(
                              textEditingController: _usernameTEController,
                              labelText: "Username",
                              hintText: "e.g. Alex Morgan",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Username is Required!";
                                }
                                return null;
                              },
                            ),
                          ),

                          SizedBox(
                            height: 105,
                            child: AppTextField(
                              textEditingController: _emailTEController,
                              labelText: "Email",
                              hintText: "e.g. alex.morgan@gmail.com",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Email is Required!";
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 80),

                      Column(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                Navigator.pushReplacementNamed(
                                  context,
                                  AddFirstWalletPage.name,
                                );
                              }
                            },
                            child: const Text("Continue"),
                          ),

                          const SizedBox(height: 12),

                          OutlinedButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                AddFirstWalletPage.name,
                              );
                            },
                            child: const Text("Skip"),
                          ),

                          const SizedBox(height: 16),

                          Text(
                            "NOTE: SKIPPING WILL PROVIDE YOU WITH A DEFAULT USERNAME AND EMAIL.\nYOU CAN CHANGE YOUR PROFILE INFO LATER.",
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
