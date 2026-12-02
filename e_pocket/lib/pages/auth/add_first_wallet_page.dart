import 'package:e_pocket/pages/walet_management/add_wallet_page.dart';
import 'package:e_pocket/widgets/auth_widget/auth_button_block.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/profile_widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart';

class AddFirstWalletPage extends StatefulWidget {
  static const name = "/add-first-wallet-page";
  const AddFirstWalletPage({super.key});

  @override
  State<AddFirstWalletPage> createState() => _AddFirstWalletPageState();
}

class _AddFirstWalletPageState extends State<AddFirstWalletPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnBoardingAppBar(showSkipButton: false),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(28, 0, 28, 40),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                SizedBox(),

                Column(
                  children: [
                    AvatarWidget(
                      avatarSize: 80,
                      avatarIcon: Icons.account_balance_wallet_outlined,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "A GOOD PLACE TO START",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith(fontWeight: .bold),
                    ),
                  ],
                ),

                Column(
                  children: [
                    Text(
                      "Let’s Set Up Your Wallet",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Give every part of your money a home.\nYou can always add more wallets later.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith(fontSize: 15),
                    ),
                  ],
                ),

                Column(
                  children: [
                    Image.asset(
                      'assets/Images/Wallet_Card_sample.png',
                      width: 345,
                      height: 112,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "NOTE: ACTUAL WALLET CARD MAY LOOK DIFFERENT",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith(fontSize: 10),
                    ),
                  ],
                ),

                AuthButtonBlock(
                  continueBtnText: Text("Create Your First Wallet"),
                  onPressedContinue: () {
                    Navigator.pushReplacementNamed(context, AddWalletPage.name);
                  },
                  skipBtnText: Text("Skip for Now"),
                  onPressedSkip: () {},
                  tipText: "NOTE: SKIPPING WILL NOOT CREATE A WALLET. YOU CAN ALWAYS ADD A WALLET LATER",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
