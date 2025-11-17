import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/core/validators/validators.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';



part '../viewModels/password_view_model.dart';


class CreatePassScreen extends StatefulWidget {
  const CreatePassScreen({super.key});

  @override
  State<CreatePassScreen> createState() => _CreatePassScreenState();
}

class _CreatePassScreenState extends State<CreatePassScreen> {
  late final _viewModel = _PasswordViewModel(context);
  @override
  Widget build(BuildContext context) {
    return PaddedScaffold(
      appBar: AppBar(
        title: Text(
          AppString.inputString.createAcct,
          style: AppTextStyles.text.mediumBold,
        ),
      ),
      body: Form(
         key: _viewModel.formkey,
        child: AutofillGroup(
          child: 
          Column(
            spacing: 40,
            children: [
              CustomInput(
                controller: _viewModel.passwordController,
                title: AppString.inputString.createPass,
                note: AppString.inputString.passRex,
                inputFormatters: InputFormatter.password,
                keyboardType: TextInputType.visiblePassword,
                // validator: (password) => InputValidator.checkPasswordValidity(password),
              ),

              MyButton(
                label: AppString.action.next,
                iscolored: false,
                onPressed:
                    !InputValidator.checkPasswordValidity(
                      _viewModel.passwordController.text,
                    )
                    ? () {}
                    : null,
                isSmallBtn: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
