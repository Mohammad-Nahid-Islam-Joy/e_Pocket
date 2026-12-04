import 'package:e_pocket/pages/dashboard/dashboard_page.dart';
import 'package:e_pocket/widgets/auth_widget/app_text_field.dart';
import 'package:e_pocket/widgets/profile_widgets/avatar_widget.dart';
import 'package:e_pocket/widgets/profile_widgets/toggleable_icon_button.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AddWalletPage extends StatefulWidget {
  static const name = "/add-wallet-page";
  const AddWalletPage({super.key});

  @override
  State<AddWalletPage> createState() => _AddWalletPageState();
}

class _AddWalletPageState extends State<AddWalletPage> {
  IconData selectedWalletIcon = Icons.account_balance_wallet_outlined;

  final _formKey = GlobalKey<FormState>();
  final _walletNameTEController = TextEditingController();
  final _initialFundsTEController = TextEditingController(text: "0.00");
  final _descriptionTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Wallet")),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 40),
            child: Form(
              key: _formKey,

              child: Column(
                children: [
                  AvatarWidget(avatarSize: 60, avatarIcon: selectedWalletIcon),

                  const SizedBox(height: 12),

                  Text(
                    "Give your money a home!",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Add only the funds this wallet holds.",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall!
                        .copyWith(fontSize: 15),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    height: 105,
                    child: AppTextField(
                      textEditingController: _walletNameTEController,
                      labelText: "Wallet name",
                      hintText: "e.g. Emergency Fund",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Wallet name is Required!";
                        }
                        return null;
                      },
                    ),
                  ),

                  SizedBox(
                    height: 105,
                    child: AppTextField(
                      textEditingController: _initialFundsTEController,

                      labelText: "Initial balance",
                      hintText: "500.00",

                      prefixText: "Tk. ",

                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}$'),
                        ),
                      ],

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Initial balance is Required!";
                        }
                        return null;
                      },
                    ),
                  ),

                  Align(
                    alignment: .centerLeft,
                    child: Text(
                      "This is separate money, not a transfer.",
                      style: Theme.of(context).textTheme.bodySmall!
                          .copyWith(fontSize: 12),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Align(
                    alignment: .centerLeft,
                    child: Text(
                      "Wallet icon",
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontWeight: .bold),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      ToggleableIconButton(
                        isWalletIconSelected:
                            selectedWalletIcon ==
                            Icons.account_balance_wallet_outlined,
                        toggleAction: () {
                          setState(() {
                            selectedWalletIcon =
                                Icons.account_balance_wallet_outlined;
                          });
                        },
                        icon: Icons.account_balance_wallet_outlined,
                      ),

                      ToggleableIconButton(
                        isWalletIconSelected:
                            selectedWalletIcon == Icons.savings_outlined,
                        toggleAction: () {
                          setState(() {
                            selectedWalletIcon = Icons.savings_outlined;
                          });
                        },
                        icon: Icons.savings_outlined,
                      ),

                      ToggleableIconButton(
                        isWalletIconSelected:
                            selectedWalletIcon == Icons.wallet_outlined,
                        toggleAction: () {
                          setState(() {
                            selectedWalletIcon = Icons.wallet_outlined;
                          });
                        },
                        icon: Icons.wallet_outlined,
                      ),

                      ToggleableIconButton(
                        isWalletIconSelected:
                            selectedWalletIcon ==
                            Icons.account_balance_outlined,
                        toggleAction: () {
                          setState(() {
                            selectedWalletIcon = Icons.account_balance_outlined;
                          });
                        },
                        icon: Icons.account_balance_outlined,
                      ),

                      ToggleableIconButton(
                        isWalletIconSelected:
                            selectedWalletIcon == Icons.gpp_good_outlined,
                        toggleAction: () {
                          setState(() {
                            selectedWalletIcon = Icons.gpp_good_outlined;
                          });
                        },
                        icon: Icons.gpp_good_outlined,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    height: 105,
                    child: AppTextField(
                      textEditingController: _descriptionTEController,
                      labelText: "Description (optional)",
                      hintText: "Add Wallet Description (optional)",
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Wallet name is Required!";
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(height: 9),

                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushNamed(context, DashboardPage.name);
                      }
                    },
                    child: Text("Save Wallet"),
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
