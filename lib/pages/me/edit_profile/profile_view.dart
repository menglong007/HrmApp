import 'dart:io';

import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('edit_profile'.tr),
      ),
      body: Obx(() {
        if(controller.isLoading.isTrue) {
          return const LoadingWidget();
        }
        if(controller.oldProfile.value == null) {
          return const ErrorStatusWidget();
        }
        final Map<String, dynamic>? json = controller.oldProfile.value?.staff?.toJson();
        return SafeArea(
          minimum: const EdgeInsets.symmetric(
            vertical: kPadding * 1.5,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: <Widget>[
                  Obx(() {
                    return ProfileUserWidget(
                      myProfileImage: controller.userProfile.value,
                      onCamera: () async {
                        final XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
                        if (image != null) {
                          controller.userProfile.value = File(image.path);
                          Get.back();
                        }
                      },
                      onGallery: () async {
                        final XFile? image = await ImagePicker()
                            .pickImage(source: ImageSource.gallery);
                        if (image != null) {
                          controller.userProfile.value = File(image.path);
                          Get.back();
                        }
                      },
                    );
                  }),
                  TextField(
                    readOnly: true,
                    expands: false,
                    controller: controller.userNameController,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'name'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: 'name'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(left: kPadding * 2, right: kPadding * 2, top: kPadding * 2),
                  TextField(
                    expands: false,
                    readOnly: true,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) {
                      Get.focusScope?.unfocus();
                    },
                    decoration: InputDecoration(
                      labelText: 'contract'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                      hintText: controller.oldProfile.value?.contract ?? "NAN",
                      hintStyle: const TextStyle(
                        fontSize: kFontSize,
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                    ),
                  ).paddingOnly(left: kPadding * 2, right: kPadding * 2, top: kPadding * 2),
                  ..._generator(json)
                ],
              ),
            ],
          ),
        );
      }),
      bottomSheet: Obx(() {
        return Visibility(
          visible: controller.isLoading.isFalse,
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: SafeArea(
              child: KTextButtonWidget(
                label: "update".tr,
                onPressed: controller.onUpdateProfile,
              ).paddingSymmetric(vertical: kPadding * 2, horizontal: kPadding * 2),
            ),
          ),
        );
      }),
    );
  }

  List<Widget> _generator(Map<String, dynamic>? json) {
    if (json == null) {
      return [];
    }
    return json.entries.map((e) {
      return TextField(
        expands: false,
        readOnly: true,
        textAlign: TextAlign.start,
        onTapOutside: (e) {
          Get.focusScope?.unfocus();
        },
        decoration: InputDecoration(
          labelText: e.key.tr.capitalizeFirst,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(kBorderRadius),
          ),
          hintText: e.value ?? "NAN",
          hintStyle: const TextStyle(
            fontSize: kFontSize,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
        ),
      ).paddingOnly(left: kPadding * 2, right: kPadding * 2, top: kPadding * 2);
    }).toList();
  }
}

class ProfileUserWidget extends StatelessWidget {
  const ProfileUserWidget(
      {super.key, this.myProfileImage, this.onGallery, this.onCamera});
  final dynamic myProfileImage;
  final Function()? onCamera;
  final Function()? onGallery;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _dynamicProfile(myProfileImage),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            child: const CircleAvatar(
              backgroundColor: kBgPrimary,
              child: Icon(
                Icons.camera_alt,
                color: kPrimaryColor,
              ),
            ),
            onTap: () {
              showModalBottomSheet<void>(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(kBorderRadius * 2),
                    topRight: Radius.circular(kBorderRadius * 2),
                  ),
                ),
                backgroundColor: Colors.white,
                builder: (BuildContext context) {
                  return SizedBox(
                    height: 150,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ListTile(
                            leading: const Icon(Icons.photo),
                            title: Text('gallery'.tr),
                            onTap: onGallery,
                          ),
                          Divider(
                            height: 1,
                            color: Colors.grey,
                            indent: Get.width * 0.04,
                            endIndent: Get.width * 0.04,
                          ),
                          ListTile(
                            leading: const Icon(Icons.camera_alt),
                            title: Text('camera'.tr),
                            onTap: onCamera,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _dynamicProfile(Object obj) {
    if (obj is String) {
      return CircleAvatar(
        radius: 60,
        backgroundImage: NetworkImage(obj),
      );
    } else if (obj is File) {
      return CircleAvatar(
        radius: 60,
        backgroundImage: FileImage(obj),
      );
    } else {
      return const CircleAvatar(
        radius: 60,
        child: Icon(Icons.error),
      );
    }
  }
}
