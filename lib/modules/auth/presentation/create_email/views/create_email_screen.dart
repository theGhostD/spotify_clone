import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart';
import 'package:spotify_clone/config/routes/routes.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/core/validators/validators.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';

part '../view_models/create_email_view_model.dart';

class CreateEmailScreen extends StatefulWidget {
  const CreateEmailScreen({super.key});

  @override
  State<CreateEmailScreen> createState() => _CreateEmailScreenState();
}

class _CreateEmailScreenState extends State<CreateEmailScreen> {
  late final _viewModel = _CreateEmailScreenViewModel(context);

  @override
  Widget build(BuildContext context) {
    print( _viewModel.emailController.value);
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
          child: Column(
            spacing: 40,
            children: [
              CustomInput(
                controller: _viewModel.emailController,
                title: AppString.inputString.whatEmail,
                note: AppString.inputString.needConfirmEmail,
                inputFormatters: InputFormatter.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => _viewModel.validator(value),
              ),

              MyButton(
                label: AppString.action.next,
                iscolored: false,
                onPressed:
                  _viewModel.canProceed
                    ? () => Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.createPassword) : null
                     ,
                isSmallBtn: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
