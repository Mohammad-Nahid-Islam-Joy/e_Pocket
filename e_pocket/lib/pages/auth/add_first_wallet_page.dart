import 'package:e_pocket/widgets/auth_widget/auth_button_block.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/profile_widgets/profile_avatar.dart';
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
      appBar: OnBoardingAppBar(),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(28, 0, 28, 53),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                SizedBox(),

                ProfileAvatar(
                  avatarSize: 80,
                  avatarIcon: Icons.account_balance_wallet_outlined,
                ),

                AuthButtonBlock(
                  continueBtnText: Text("Create Your First Wallet"),
                  onPressedContinue: () {},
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
