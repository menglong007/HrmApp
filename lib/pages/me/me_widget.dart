import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'dart:math';


class ProfileListTileWidget extends StatelessWidget {
  const ProfileListTileWidget({
    super.key,
    required this.profile
  });

  final MyProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        minRadius: kBorderRadius * 2,
        maxRadius: kBorderRadius * 5,
        backgroundColor: kBgPrimary,
        backgroundImage: profile.profile != null ? NetworkImage(profile.profile!) : null,
        child: profile.profile == null ? const Icon(Icons.person) : null,
      ),
      title: Text(profile.username == "" ? "Guest ${Random().nextInt(100)}" : profile.username),
      subtitle: profile.contract != null ? profile.contract == "" ? null : Text(profile.contract!) : null,
      // trailing: Padding(
      //   padding: const EdgeInsets.only(right: kPadding * 1.5),
      //   child: Transform.flip(
      //     flipX: true,
      //     child: const Icon(Icons.arrow_back_ios_sharp),
      //   ),
      // ),
    );
  }
}