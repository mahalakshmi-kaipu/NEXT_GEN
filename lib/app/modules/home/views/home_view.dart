import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'package:next_gen/app/modules/common/constants/ui_constants.dart';
import 'package:next_gen/app/modules/common/helpers/common_functions.dart';
import 'package:next_gen/app/modules/common/styles/styles.dart';
import 'package:next_gen/app/modules/common/views/animated_background_view.dart';
import 'package:next_gen/app/modules/common/views/primary_button.dart';
import 'package:next_gen/app/routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBackgroundView(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: k24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Spacer(flex: 3),
                          Text(
                            'Experience\nthe Next Gen',
                            style: textWith48FontW700(black).copyWith(
                              fontSize: 56,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: k24),
                          Text(
                            'Search smarter\nOrder faster\nBook anything with AI',
                            style: textWith18FontW400(grey3).copyWith(
                              height: 1.5,
                            ),
                          ),
                          const Spacer(flex: 1),
                          PrimaryButton(
                            text: "Let's Go",
                            borderRadius: k100,
                            onPressed: () {
                              navigationService.toNamed(Routes.LANDING_TRANSITION);
                            },
                          ),
                          const SizedBox(height: k40),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
