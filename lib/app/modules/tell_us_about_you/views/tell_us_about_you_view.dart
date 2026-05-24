import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';
import 'package:next_gen/app/modules/common/views/animated_background_view.dart';
import 'package:next_gen/app/modules/common/views/common_dropdown_view.dart';
import 'package:next_gen/app/modules/common/views/common_text_form_field_view.dart';
import 'package:next_gen/app/modules/common/views/primary_button.dart';

import '../controllers/tell_us_about_you_controller.dart';

class TellUsAboutYouView extends GetView<TellUsAboutYouController> {
  const TellUsAboutYouView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBackgroundView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: k20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(),
                          Text(
                            "Tell us about you",
                            style: textWith28FontW700(grey2),
                          ),
                          const SizedBox(height: k6),
                          Text(
                            "Just a few details to set up your profile",
                            style: textWith16FontW500(textPrimary),
                          ),
                          const SizedBox(height: k40),
                          CommonTextFormFieldView(
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.name,
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                            labelText: "First Name",
                            hintText: "Enter your first name",
                            onChange: (String? value) {
                              controller.fullName.value = value;
                            },
                            validator: MultiValidator([
                              RequiredValidator(
                                  errorText: "ⓘ Please enter your First Name!"),
                            ]),
                          ),
                          const SizedBox(height: k20),
                          CommonTextFormFieldView(
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.name,
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                            labelText: "Last Name",
                            hintText: "Enter your Last name",
                            onChange: (String? value) {
                              controller.lastName.value = value;
                            },
                            validator: MultiValidator([
                              RequiredValidator(
                                  errorText: "ⓘ Please enter your Last Name!"),
                            ]),
                          ),
                          const SizedBox(height: k20),
                          Obx(() {
                            return CommonDropDownView(
                              labelText: "Gender",
                              hintText: "Select Gender",
                              value: controller.selectedGender.value,
                              items: controller.genderOptions.map((gender) {
                                return DropdownMenuItem(
                                  value: gender['label'],
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(gender['label'],
                                          style: textWith14FontW400(black)),
                                      Icon(gender['icon'],
                                          size: 20, color: black),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                controller.selectedGender.value = value;
                              },
                            );
                          }),
                          const SizedBox(
                            height: k30,
                          ),
                          Center(
                            child: Text(
                              "ⓘ You can update this anytime in your profile",
                              style: textWith14FontW500(textTeritiary1),
                            ),
                          ),
                          const SizedBox(
                            height: k14,
                          ),
                          Obx(() {
                            return PrimaryButton(
                              text: "Continue",
                              borderRadius: k12,
                              isEnabled: controller.isFormValid,
                              onPressed: () {},
                            );
                          }),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Report",
                                style: textWith14FontW500(textPrimary),
                              ),
                              Text(" Terms of Use",
                                  style: textWith14FontW600(
                                    blue,
                                  )),
                              Text(
                                " &",
                                style: textWith14FontW500(textPrimary),
                              ),
                              Text("  Privacy Policy.",
                                  style: textWith14FontW600(
                                    blue,
                                  )),
                            ],
                          ),
                          const SizedBox(
                            height: k100,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
