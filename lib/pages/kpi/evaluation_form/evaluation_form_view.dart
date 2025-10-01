import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class EvaluationFormView extends GetView<EvaluationFormController> {
  const EvaluationFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        title: Text(
          Get.arguments['date'] ?? 'null',
          style: const TextStyle(
            fontSize: kFontSize * 1.3,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Get.isDarkMode ? Colors.white : kPrimaryColor,),
          onPressed: () {
            Get.back(result: true);
          }
        )
      ),

      bottomSheet: Obx(() {
        return Visibility(
          visible: controller.kpiState.value.isSuccess && controller.state?.status != 'Approved' && Get.arguments['staffId'] != null,
          child: SafeArea(
            minimum: const EdgeInsets.symmetric(vertical: kPadding * 2),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: kPadding * 2, horizontal: kPadding * 2),
              child: KTextButtonWidget(
                label: "approved".tr,
                onPressed: controller.onApproved,
              ),
            ),
          ),
        );
      }),
      body: controller.obx((state) {
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InputTileWidget(
                      label: "name".tr,
                      value: controller.kpiForm.value!.staff,
                      backgroundColor: Colors.transparent,
                    ),
                  ),
                  FittedBox(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: kPadding * 2, vertical: kPadding),
                      margin: const EdgeInsets.symmetric(horizontal: kPadding),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget> [
                          Text("ពិន្ទុសរុប៖", style: GoogleFonts.battambang(color: Get.isDarkMode ? Colors.white : kLabelTextFieldColor), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context)),),
                          Text("${controller.kpiForm.value!.score}/120", style: const TextStyle(fontSize: kFontSize * 1.06), textScaler: TextScaler.linear(ScaleSize.textScaleFactor(context))),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              InputTileWidget(
                label: "roll".tr,
                value: controller.kpiForm.value!.position,
                backgroundColor: Get.isDarkMode ? Colors.black12.withValues(alpha: 0.0) : Colors.white,
              ),
              InputTileWidget(
                label: "status".tr,
                value: controller.kpiForm.value!.status,
                backgroundColor: Get.isDarkMode ? Colors.black12.withValues(alpha: 0.0) : Colors.white,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: kPadding, horizontal: kPadding * 2),
                child: Column(
                  children: ListTile.divideTiles(
                      context: context,
                      tiles: List.generate(controller.kpiForm.value!.evaluationType.length, (index) {
                        final topic = controller.kpiForm.value!.evaluationType[index];
                        return ListTile(
                          title: Text(topic.name, style: const TextStyle(fontSize: kFontSize * 1.2,).addFontKhmer(),),
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(kBorderRadius / 2),
                              color: kBgPrimary,
                            ),
                            child: Center(child: Text('${index + 1}', style: const TextStyle(color: Colors.black, fontSize: kFontSize * 1.1),)),
                          ),
                          trailing: topic.score > 0 ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("${topic.score} ពិន្ទុ"),
                              const Gap(kSpace),
                              Transform.flip(
                                flipX: true,
                                child: const Icon(Icons.arrow_back_ios_new_outlined),
                              ),
                            ],
                          ) : Transform.flip(
                          flipX: true,
                          child: const Icon(Icons.arrow_back_ios_new_outlined),
                          ),
                          splashColor: kPrimaryColor.withValues(alpha: 0.2),
                          onTap: () async {
                           final result = await Get.toNamed(
                             PagesRoute.evaluationQuestionnaire(Get.parameters['id']!, topic.id),
                             arguments: {
                               "staffId": Get.arguments['staffId'],
                             },
                           );
                            if (result != null) {
                              controller.fetchKPIForm();
                            }
                          },
                        );
                      })
                  ).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: kPadding, horizontal: kPadding * 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "សម្គាល់ ៖",
                      style: const TextStyle(fontSize: kFontSize * 1.1,).addFontKhmer().addBold(),
                    ),
                    Text(
                      "1 = មិនល្អខ្លាំង; 2 = មិនល្អ; 3 = ធម្មតា; 4 = ល្អ; 5 = ល្អណាស់",
                      style: const TextStyle(fontSize: kFontSize * 1.1,).addFontKhmer(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
        onLoading: const LoadingWidget(),
        onEmpty: const NoRecordsFoundWidget(),
        onError: (error) => const ErrorStatusWidget(),
      )
    );
  }
}