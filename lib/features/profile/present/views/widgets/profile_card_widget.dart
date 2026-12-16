import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:universal_io/io.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/utils/storage_url.dart';
import '../../../../../core/utils/extensions/theme_ext.dart';
import '../../../../../core/widgets/camera_button_widget.dart';

class ProfileCardWidget extends StatelessWidget {
  final String name;
  final String username;
  final String? imageUrl;
  final VoidCallback? onImageSelected;
  final File? selectedImage;
  final Function(String)? onNameChanged;
  final Function(String)? onUserNameChanged;
  final bool isEditing;

  const ProfileCardWidget({
    super.key,
    required this.name,
    required this.username,
    this.imageUrl,
    this.onImageSelected,
    this.selectedImage,
    this.onNameChanged,
    this.onUserNameChanged,
    this.isEditing = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1024;
        return Container(
          height: 320.h,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          margin: EdgeInsets.only(top: 25.h),
          decoration: BoxDecoration(
            color: context.colorScheme.surface,
            borderRadius: .circular(16.r),
            border: Border.all(color: context.colorScheme.outline),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: const Offset(0, 4),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          child: isWide
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    avatar(context),
                    Gap(7.5.w),
                    DataWidget(
                      isWide: isWide,
                      isEditing: isEditing,
                      name: name,
                      onNameChanged: onNameChanged,
                      username: username,
                      onUserNameChanged: onUserNameChanged,
                    ),
                    const Spacer(),
                  ],
                )
              : Column(
                  mainAxisAlignment: .spaceEvenly,
                  crossAxisAlignment: .center,
                  spacing: 5.h,
                  children: [
                    Gap(5.h),
                    avatar(context),
                    DataWidget(
                      isWide: isWide,
                      isEditing: isEditing,
                      name: name,
                      onNameChanged: onNameChanged,
                      username: username,
                      onUserNameChanged: onUserNameChanged,
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget avatar(BuildContext context) {
    return Stack(
      children: [
        _buildAvatarImage(context),
        if (isEditing)
          Positioned(
            bottom: 5.h,
            right: 5.w,
            child: CameraButton(
              size: 32.w,
              onPressed: () {
                onImageSelected?.call();
              },
            ),
          ),
      ],
    );
  }

  //  CircleAvatar(
  //       radius: radius,
  //       backgroundColor: Colors.black,
  //       child: CircleAvatar(
  //         radius: radius - 2,
  //         backgroundImage: profile.avatar != null
  //             ? NetworkImage(profile.avatar!)
  //             : null,
  //         child: profile.avatar == null
  //             ? const Icon(Icons.person, size: 50)
  //             : null,
  //       ),
  //     )
  Widget _buildAvatarImage(BuildContext context) {
    ImageProvider? avatarImage;
    if (selectedImage != null) {
      avatarImage = FileImage(selectedImage!);
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      // The avatar comes from the backend public disk as a relative path, so it
      // needs the same `/storage/` prefix as product and category images.
      final resolved = resolveStoredImageUrl(imageUrl!);
      if (resolved.isNotEmpty) {
        avatarImage = NetworkImage(
          '$resolved?t=${DateTime.now().millisecondsSinceEpoch}',
        );
      }
    }
    final double radius = 50;
    final scheme = context.colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primary,
      child: CircleAvatar(
        radius: radius - 2,
        // width: 140.w,
        // height: 140.h,
        // decoration: BoxDecoration(
        //   color: LightColors().primary,
        //   shape: BoxShape.circle,
        //   image:
        // ),
        backgroundImage: avatarImage,
        child: avatarImage == null
            ? Center(
                child: FaIcon(
                  FontAwesomeIcons.circleUser,
                  color: scheme.onPrimary,
                  size: 50,
                ),
              )
            : null,
      ),
    );
  }
}

class DataWidget extends StatelessWidget {
  const DataWidget({
    super.key,
    required this.isWide,
    required this.isEditing,
    required this.name,
    required this.onNameChanged,
    required this.username,
    required this.onUserNameChanged,
  });

  final bool isWide;
  final bool isEditing;
  final String name;
  final Function(String)? onNameChanged;
  final String username;
  final Function(String)? onUserNameChanged;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: isWide ? .start : .center,
        mainAxisSize: MainAxisSize.min,
        spacing: isEditing ? 10.h : 0.h,
        children: [
          NameWidget(
            name: name,
            onNameChanged: onNameChanged,
            isEditing: isEditing,
          ),
          if (!isEditing)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                username,
                style: TextStyle(
                  fontSize: 20.sp,
                  color: context.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            TextFormField(
              initialValue: username,
              onChanged: onUserNameChanged,
              enabled: isEditing,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                filled: isEditing,
                fillColor: isEditing
                    ? context.colorScheme.surfaceContainerHigh
                    : Colors.transparent,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isEditing ? 12.w : 0,
                  vertical: 8.h,
                ),
                border: OutlineInputBorder(
                  borderSide: isEditing
                      ? BorderSide(color: context.colorScheme.primary)
                      : BorderSide.none,
                ),
                hintText: "اسم المستخدم",
              ),
              style: TextStyle(
                fontSize: 20.sp,
                color: context.colorScheme.onSurface.withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
              ),
              validator: (v) {
                return UsernameFormInput.dirty(v ?? '').errorMessage;
              },
            ),
          Gap(14.h),
        ],
      ),
    );
  }
}

class NameWidget extends StatelessWidget {
  const NameWidget({
    super.key,
    required this.name,
    required this.onNameChanged,
    required this.isEditing,
  });

  final String name;
  final Function(String)? onNameChanged;
  final bool isEditing;

  @override
  Widget build(BuildContext context) {
    var textStyle = TextStyle(
      fontSize: 26.sp,
      fontWeight: FontWeight.w800,
      color: context.colorScheme.onSurface,
    );
    return !isEditing
        ? Text(name, style: textStyle)
        : TextFormField(
            initialValue: name,
            onChanged: onNameChanged,
            enabled: isEditing,
            textAlign: TextAlign.start,
            textDirection: TextDirection.rtl,
            decoration: InputDecoration(
              filled: isEditing,
              fillColor: isEditing
                  ? context.colorScheme.surfaceContainerHigh
                  : Colors.transparent,
              contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              border: OutlineInputBorder(
                borderSide: isEditing
                    ? BorderSide(color: context.colorScheme.primary)
                    : BorderSide.none,
              ),
              hintText: "الاسم",
            ),
            style: textStyle,
            validator: (v) {
              return GenericFormInput.dirty(
                value: v ?? '',
                minLength: 9,
                maxLength: 15,
                errorMessages: const {
                  GenericValidationError.empty: 'يرجى إدخال الاسم',
                  GenericValidationError.short: 'الاسم قصير جدًا',
                  GenericValidationError.long: 'الاسم طويل جدًا',
                },
              ).errorMessage;
            },
          );
  }
}
