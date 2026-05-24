import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';
import 'package:next_gen/app/modules/common/views/animated_background_view.dart';
import 'package:next_gen/app/modules/common/views/common_text_form_field_view.dart';
import 'package:next_gen/app/modules/common/views/primary_button.dart';
import 'package:form_field_validator/form_field_validator.dart';

import '../controllers/signin_controller.dart';

class SigninView extends GetView<SigninController> {
  const SigninView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBackgroundView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(flex: 3,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: k24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sign in \nto continue',
                        style: textWith28FontW700(black)),
                    const SizedBox(height: k8),
                    Text(
                      'Enter your mobile number to proceed',
                      style: textWith16FontW500(textPrimary),
                    ),
                    const SizedBox(
                      height: k40,
                    ),
                    CommonTextFormFieldView(
                      textInputAction: TextInputAction.next,
                      onChange: (String? value) {
                        controller.mobileNumber.value = value;
                      },
                      maxLength: 10,
                      labelText: "Mobile Number",
                      hintText: "e.g. +91 9012XXXXXX",
                      inputType: "NUMBER",
                      keyboardType: TextInputType.phone,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: MultiValidator([
                        RequiredValidator(
                            errorText: "ⓘ Please enter phone number!"),
                        MinLengthValidator(10,
                            errorText: "ⓘ Invalid phone number!"),
                        MaxLengthValidator(10,
                            errorText: "ⓘ Invalid phone number!")
                      ]),
                    ),
                    const SizedBox(height: k24),
                    Obx(() {
                      return PrimaryButton(
                        text: "Get OTP",
                        onPressed: () {
                          controller.onGetOTPBtnClick();
                        },
                        isEnabled: controller.mobileNumber.value?.length == 10,
                      );
                    }),
                    const SizedBox(height: k40),
                    Text(
                      'ⓘ Your number stays private and is never shared',
                      style: textWith14FontW400(grey4),
                    ),
                    const SizedBox(height: k50),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
