import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/helpers/common_functions.dart';
import 'package:next_gen/app/modules/signin/views/verify_mobile_number_otp_view.dart';
import 'package:next_gen/app/routes/app_pages.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class SigninController extends GetxController {
  var isTimerRunning = false.obs;
  var isOTPInvalid = false.obs;

  var otp = ''.obs;
  late StopWatchTimer stopWatchTimer;
  Rx<String?> mobileNumber = (null as String?).obs;
  void resetTimer() {
    if (!isTimerRunning.value) {
      startTimerAction();
    }
  }

  onGetOTPBtnClick() {
    navigationService.to(VerifyMobileNumberOtpView());
    startTimerAction();
  }

  void validateOTP(String pin) {
    otp.value = pin;
    if (pin.isEmpty || pin != "123456") {
      isOTPInvalid.value = true;
    } else {
      isOTPInvalid.value = false;
    }
  }

  void onConfirmButtonClick() {
    validateOTP(otp.value);
    if (!isOTPInvalid.value) {
navigationService.offNamed(Routes.TELL_US_ABOUT_YOU);
    }
  }

  void startTimerAction() {
    isTimerRunning.value = true;
    stopWatchTimer = StopWatchTimer(
      mode: StopWatchMode.countDown,
      presetMillisecond:
          StopWatchTimer.getMilliSecFromSecond(SEND_OTP_DURATION),
      onEnded: () {
        isTimerRunning.value = false;
      },
    );
    stopWatchTimer.onExecute.add(StopWatchExecute.start);
  }
}
