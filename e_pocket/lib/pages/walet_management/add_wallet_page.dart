import 'package:e_pocket/widgets/auth_widget/app_text_field.dart';
import 'package:e_pocket/widgets/profile_widgets/avatar_widget.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AddWalletPage extends StatefulWidget {
  static const name = "/add-wallet-page";
  const AddWalletPage({super.key});

  @override
  State<AddWalletPage> createState() => _AddWalletPageState();
}

class _AddWalletPageState extends State<AddWalletPage> {
  final _formKey = GlobalKey<FormState>();
  final _walletNameTEController = TextEditingController();
  final _initialFundsTEController = TextEditingController(text: "0.00");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Wallet")),

      body: SafeArea(
        child: Form(
          key: _formKey,

          child: Column(
            children: [
              AvatarWidget(avatarSize: 80, avatarIcon: Icons.abc_outlined),

              Text(
                "Give your money a home!",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              Text(
                "Add only the funds this wallet holds.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall!
                    .copyWith(fontSize: 15),
              ),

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

                  keyboardType: TextInputType.numberWithOptions(decimal: true),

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

              ElevatedButton(
                onPressed: () {
                  _formKey.currentState!.validate();
                },
                child: Text("Save Wallet"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
