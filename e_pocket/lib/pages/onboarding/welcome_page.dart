import 'package:e_pocket/pages/auth/add_user_page.dart';
import 'package:e_pocket/pages/onboarding/initial_wallet_setup.dart';
import 'package:e_pocket/pages/onboarding/onboarding_page_one.dart';
import 'package:flutter/services.dart';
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },

      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: .end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AddUserPage.name,
                    (route) => route.settings.name == WelcomePage.name,
                  );
                },
                child: Text(
                  "Skip",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),

        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsetsGeometry.fromLTRB(28, 176, 28, 53),
              child: Column(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Column(
                    children: [
                      Image.asset(
                        'assets/Images/logo.png',
                        width: 300,
                        height: 300,
                      ),

                      Text(
                        "E-Pocket",
                        style: Theme.of(context).textTheme.displayLarge,
                      ),

                      Text(
                        "Take control of your money.",
                        style: Theme.of(context).textTheme.bodySmall!
                            .copyWith(fontSize: 15),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, OnboardingPageOne.name);
                        },
                        child: Text("Let's Go!"),
                      ),

                      SizedBox(height: 15),

                      Text(
                        "A LITTLE CLARITY. EVERY DAY.",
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
    );
  }
}
