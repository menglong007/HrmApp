import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'dart:math';

import 'package:get/get.dart';

class ListTileProfileWidget extends StatelessWidget {
  const ListTileProfileWidget({
    super.key,
    this.title,
    this.urlImage,
    this.subtitle,
    this.onTap,
    this.isTrailing,
    this.tileColor,
  });

  final String? title;
  final String? urlImage;
  final String? subtitle;
  final void Function()? onTap;
  final bool? isTrailing;
  final Color? tileColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: kPadding / 2, horizontal: kPadding * 2),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kBorderRadius),
        ),
        onTap: onTap,
        tileColor: tileColor ?? Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: kPadding * 1.5),
        leading: CircleAvatar(
          minRadius: kBorderRadius * 2,
          maxRadius: kBorderRadius * 5,
          backgroundColor: kBgPrimary,
          backgroundImage: urlImage != null ? NetworkImage(urlImage!) : null,
          child: urlImage == null ? const Icon(Icons.person) : null,
        ),
        visualDensity: const VisualDensity(vertical: 3.0),
        title: Text(title ?? "Guest ${Random().nextInt(100)}"),
        subtitle: Text(subtitle ?? 'NAN'),
        trailing: Visibility(
          visible: isTrailing ?? true,
          child: Padding(
            padding: const EdgeInsets.only(right: kPadding * 1.5),
            child: Transform.flip(
              flipX: true,
              child: const Icon(Icons.arrow_back_ios_sharp),
            ),
          ),
        ),
      ),
    );
  }
}

class ListTileProfileMemberWidget extends StatelessWidget {
  const ListTileProfileMemberWidget({
    super.key,
    this.title,
    this.urlImage,
    this.subtitle,
    this.onAttendance,
    this.onKPI,
    this.tileColor,
  });

  final String? title;
  final String? urlImage;
  final String? subtitle;
  final void Function()? onAttendance;
  final void Function()? onKPI;
  final Color? tileColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          vertical: kPadding / 2, horizontal: kPadding * 2),
      child: ListTile(
        onTap: onAttendance,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kBorderRadius),
        ),
        tileColor: tileColor ?? Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: kPadding / 6),
        leading: CircleAvatar(
          minRadius: kBorderRadius * 2,
          maxRadius: kBorderRadius * 5,
          backgroundColor:
              Get.isDarkMode ? Theme.of(context).cardColor : kBgPrimary,
          child: urlImage == null
              ? const Icon(Icons.person)
              : CachedNetworkImage(
                  imageUrl: urlImage!.startsWith('http')
                      ? urlImage!
                      : '${RemoteConfigService.baseUrlBucket}/$urlImage',
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      CircularProgressIndicator(
                    value: downloadProgress.progress,
                  ),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
        ),
        visualDensity: VisualDensity.compact,
        title: Text(title ?? "Guest ${Random().nextInt(100)}"),
        subtitle: Text(subtitle ?? 'NAN'),
      ),
    );
  }
}
