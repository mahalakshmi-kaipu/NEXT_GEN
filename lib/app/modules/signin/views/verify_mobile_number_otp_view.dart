import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';
import 'package:next_gen/app/modules/common/views/animated_background_view.dart';
import 'package:next_gen/app/modules/common/views/primary_button.dart';
import 'package:next_gen/app/modules/signin/controllers/signin_controller.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class VerifyMobileNumberOtpView extends GetView<SigninController> {
  const VerifyMobileNumberOtpView({Key? key}) : super(key: key);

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
                          const Spacer(flex: 3),
                          Text(
                            "Verify \nyour number",
                            style: textWith28FontW700(textPrimary1),
                          ),
                          const SizedBox(height: k6),
                          Text(
                            "We’ve sent a 6-digit code to +91 •••• 1234",
                            style: textWith16FontW500(textPrimary),
                          ),
                          const SizedBox(height: k32),
                          Obx(() {
                            return PinCodeTextField(
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                              ],
                              cursorColor: blue,
                              keyboardType: TextInputType.number,
                              length: 6,
                              obscureText: false,
                              textStyle: textWith16FontW500(textPrimary),
                              errorTextSpace: k25,
                              validator: (value) {
                                if (controller.isOTPInvalid.value) {
                                  return "ⓘ Invalid OTP!";
                                }
                                if (value == null || value.isEmpty) {
                                  return "ⓘ Please enter the OTP!";
                                }
                                return null;
                              },
                              pinTheme: PinTheme(
                                fieldOuterPadding: EdgeInsets.zero,
                                shape: PinCodeFieldShape.box,
                                borderWidth: 1,
                                borderRadius: BorderRadius.circular(k12),
                                fieldHeight: 50,
                                fieldWidth: 45,
                                selectedColor: controller.isOTPInvalid.value
                                    ? errorColor
                                    : blue,
                                inactiveColor: controller.isOTPInvalid.value
                                    ? errorColor
                                    : grey2.withOpacity(0.5),
                                inactiveFillColor: Colors.transparent,
                                activeColor: controller.isOTPInvalid.value
                                    ? errorColor
                                    : blue,
                                errorBorderColor: errorColor,
                                activeFillColor: Colors.transparent,
                                selectedFillColor: Colors.transparent,
                              ),
                              enableActiveFill: true,
                              animationType: AnimationType.none,
                              onChanged: (pin) {
                                controller.otp.value = pin;
                                if (controller.isOTPInvalid.value) {
                                  controller.isOTPInvalid.value = false;
                                }
                              },
                              appContext: context,
                            );
                          }),
                          const SizedBox(height: k16),
                          Obx(() {
                            return controller.isTimerRunning.value
                                ? StreamBuilder<int>(
                                    stream: controller.stopWatchTimer.rawTime,
                                    initialData:
                                        controller.stopWatchTimer.rawTime.value,
                                    builder: (context, snap) {
                                      final value = snap.data!;
                                      final displayTime =
                                          StopWatchTimer.getDisplayTime(
                                        value,
                                        hours: false,
                                        milliSecond: false,
                                        minute: true,
                                      );
                                      return Text(
                                        'Resend in $displayTime',
                                        style: textWith14FontW400(textSecondary),
                                      );
                                    },
                                  )
                                : const SizedBox.shrink();
                          }),
                          SizedBox(height: k16),
                          Center(
                            child: Text(
                              "Enter the code you received via SMS",
                              style: textWith14FontW500(textPrimary),
                            ),
                          ),
                          const Spacer(),
                          Obx(() {
                            return PrimaryButton(
                              text: "Verify",
                              onPressed: () {
                                if (controller.otp.value.length == 6) {
                                  controller.onConfirmButtonClick();
                                } else {
                                  controller.isOTPInvalid.value = true;
                                }
                              },
                              isEnabled: controller.otp.value.length == 6,
                            );
                          }),
                          const SizedBox(height: k16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Didn’t get the code? ",
                                style: textWith14FontW500(textPrimary),
                              ),
                              Obx(() {
                                return InkWell(
                                  onTap: controller.isTimerRunning.value
                                      ? null
                                      : () {
                                          controller.resetTimer();
                                        },
                                  child: Text(
                                    "Resend OTP",
                                    style: textWith14FontW600(
                                      controller.isTimerRunning.value
                                          ? grey3
                                          : blue,
                                    ),
                                  ),
                                );
                              }), Text(
                                " (after 30s)",
                                style: textWith14FontW500(textPrimary),
                              ),
                            ],
                          ),
                          const SizedBox(height: k24),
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
