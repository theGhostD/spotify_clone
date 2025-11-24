import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
part '../viewModels/create_name_view_model.dart';

class CreateNameScreen extends StatefulWidget {
  const CreateNameScreen({super.key});

  @override
  State<CreateNameScreen> createState() => _CreateNameScreenState();
}

class _CreateNameScreenState extends State<CreateNameScreen> {
  late final _viewModel = _CreateNameViewModel(context);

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
        child: AutofillGroup(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomInput(
                    controller: _viewModel.nameController,
                    title: AppString.inputString.name,
                    note: AppString.inputString.appear,

                    keyboardType: TextInputType.name,
                  ),

                  SizedBox(height: 31),
                  Divider(),
                  SizedBox(height: 25),

                  Text(
                    AppString.uiString.tapping,
                    style: AppTextStyles.text.xsSemiBold,
                  ),
                  SizedBox(height: 16),
                  Text(
                    AppString.uiString.terms,
                    style: AppTextStyles.text.xsSemiBold.copyWith(
                      color: AppColors.primary,
                    ),
                  ),

                  SizedBox(height: 16),

                  Text(
                    AppString.uiString.learnMore,
                    style: AppTextStyles.text.xsSemiBold.copyWith(
                      height: 10 / 8,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    AppString.uiString.privacy,
                    style: AppTextStyles.text.xsSemiBold.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 100),
                child: MyButton(
                  label: AppString.action.createAccount,
                  iscolored: false,
                  onPressed: () {},
                  isSmallBtn: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
