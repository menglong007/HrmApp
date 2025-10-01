import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
class QuestionnaireView extends GetView<QuestionnaireController> {
  const QuestionnaireView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Obx(() {
          return Text(
            controller.listQuestionnaire.value?.evaluationType ?? "",
            style: const TextStyle(
              fontSize: kFontSize * 1.5,
            ).addFontKhmer(),
          );
        }),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Get.isDarkMode ? Colors.white : kPrimaryColor,),
          onPressed: () {
            Get.back(result: true);
          },
        ),
      ),
      body: controller.obx((state) {
        return SafeArea(
          minimum: const EdgeInsets.symmetric(horizontal: kPadding * 1.5, vertical: kPadding * 1.5),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  children: List.generate(controller.listQuestionnaire.value!.listEvaluateRates.length, (index) {
                    return Obx(() {
                      return QuestionWidget(
                        question: controller.listQuestionnaire.value!.listEvaluateRates[index].question,
                        score: controller.listQuestionnaire.value!.listEvaluateRates[index].score,
                        onChanged: (value) {
                          if(Get.arguments['staffId'] != null) {
                            return;
                          }
                          controller.listQuestionnaire.value!.listEvaluateRates[index].score = value!;
                          controller.listQuestionnaire.refresh();
                        },
                      );
                     });
                    },
                  ),
                ),
                const Gap(kSpace),
                Obx(() {
                  return Visibility(
                    visible: Get.arguments['staffId'] == null,
                    child: Visibility(
                      visible: controller.isAllQuestionAnswered() ?? false ,
                      child: Container(
                        width: Get.width,
                        padding: const EdgeInsets.symmetric(horizontal: kPadding),
                        child: KTextButtonWidget(
                          label: 'submit'.tr,
                          onPressed: controller.submitQuestionnaire,
                          color: kPrimaryColor,
                        ),
                      ),
                    ),
                  );
                })
              ],
            ),
          ),
        );
      },
        onLoading: const LoadingWidget(),
        onEmpty: const NoRecordsFoundWidget(),
        onError: (error) => const ErrorStatusWidget(),
      ),
    );
  }
}

class QuestionTextWidget extends StatelessWidget {
  const QuestionTextWidget({
    super.key,
    required this.question,
  });

  final String question;

  @override
  Widget build(BuildContext context) {
    String subString = "Q: $question";
    List<TextSpan> textSpan = [];
    subString.splitMapJoin(RegExp('“([^”]+)”'),
      onMatch: (match) {
        textSpan.add(
          TextSpan(
            text: match.group(0),
            style: const TextStyle(
              fontSize: kFontSize * 1.1,
              color: kDangerColor,
            ).addFontKhmer(),
          ),
        );
        return "";
      },
      onNonMatch: (match) {
        textSpan.add(
          TextSpan(
            text: match,
            style: TextStyle(
              fontSize: kFontSize * 1.1,
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ).addFontKhmer(),
          ),
        );
        return "";
      }
    );
    return RichText(
      text: TextSpan(children: textSpan),
    );
  }
}

class QuestionWidget extends StatelessWidget {
  const QuestionWidget({
    super.key,
    required this.question,
    required this.score,
    required this.onChanged,
  });
  final String question;
  final int score;
  final ValueChanged<int?> onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding * 1.5),
      margin: const EdgeInsets.symmetric(horizontal: kPadding, vertical: kPadding ),
      width: Get.width,
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.black26 : kTextFieldColor,
        borderRadius: BorderRadius.circular(kBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget> [
          QuestionTextWidget(question: question),
          const Gap(kSpace),
          SizedBox(
            width: Get.width,
            child: SegmentedButton(
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: Get.isDarkMode ? Colors.grey.withValues(alpha: 0.3) : kBgPrimary,
                selectedForegroundColor: Get.isDarkMode ? Colors.white : kPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kBorderRadius),
                ),
              ),
              segments: const <ButtonSegment<int>>[
                ButtonSegment<int>(
                  value: 1,
                  label: Text('1'),
                ),
                ButtonSegment<int>(
                  value: 2,
                  label: Text('2'),
                ),
                ButtonSegment<int>(
                  value: 3,
                  label: Text('3'),
                ),
                ButtonSegment<int>(
                  value: 4,
                  label: Text('4'),
                ),
                ButtonSegment<int>(
                  value: 5,
                  label: Text('5'),
                ),
              ],
              selected: <int> {score},
              onSelectionChanged: (Set<int> newSelection) {
                onChanged(newSelection.first);
              },
            ),
          ),
        ],
      ),
    );
  }
}
