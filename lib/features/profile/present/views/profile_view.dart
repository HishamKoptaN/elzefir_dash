import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:form_inputs/form_inputs.dart';
import 'package:formz/formz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/di/dependency_injection.dart';
import '../../../../core/utils/extensions/theme_ext.dart';
import '../../../../core/routing/utils/navigation_service.dart';

import '../../../../core/widgets/bg_container_widget.dart';
import '../../../../core/widgets/contact_field_widget.dart';
import '../../../../core/widgets/feedback/app_snackbar.dart';
import '../../../../core/widgets/feedback/error_content_widget.dart';
import '../../../auth/reset_password/present/views/reset_pass_view.dart';
import '../bloc/profile_bloc.dart';
import 'widgets/profile_card_widget.dart';

import 'package:universal_io/io.dart';

import 'widgets/profile_phone_widget.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});
  static const String routeName = 'profile';
  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
  }

  Future<File?> _selectImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );
      if (image != null && mounted) {
        return File(image.path);
      }
    } catch (e) {
      // الهاتف قد يرفض تغيير الصورة (permissions/مسار غير صالح) — لا نخنق
      // الشاشة؛ يبقى الاختيار السابق كما هو.
    }
    return null;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBloc, ProfileState>(
      bloc: getIt<ProfileBloc>(),
      listener: (context, state) {
        state.whenOrNull(
          success: () {
            context.showSuccessSnackBar(title: 'تم تحديث الملف الشخصي بنجاح');
          },
          failure: (apiErrorModel) {
            context.showErrorSnackBar(title: apiErrorModel.title);
          },
        );
      },
      builder: (context, state) {
        return state.maybeMap(
          loaded: (state) {
            final canSubmit =
                state.updatedProfile?.canSubmit(original: state.profile) ??
                false;
            final isSaving = state.formzSubmissionStatus.isInProgress;
            final isSaveDisabled =
                isSaving || (state.updatedProfile != null && !canSubmit);
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Skeletonizer(
                enabled: state.isLoading,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      spacing: 25.h,
                      children: [
                        ProfileCardWidget(
                          name:
                              state.updatedProfile?.name?.value ??
                              state.profile.name?.value ??
                              'غير محدد',
                          username:
                              state.updatedProfile?.username?.value ??
                              state.profile.username?.value ??
                              'غير محدد',
                          imageUrl: state.profile.avatar?.toString(),
                          selectedImage: state.updatedProfile?.selectedImage,
                          isEditing: state.updatedProfile != null,
                          onNameChanged: (value) {
                            getIt<ProfileBloc>().add(
                              ProfileEvent.dataChanged(
                                updatedProfile:
                                    (state.updatedProfile ?? state.profile)
                                        .copyWith(
                                          name: GenericFormInput.dirty(
                                            value: value,
                                          ),
                                        ),
                              ),
                            );
                          },
                          onUserNameChanged: (value) {
                            getIt<ProfileBloc>().add(
                              ProfileEvent.dataChanged(
                                updatedProfile:
                                    (state.updatedProfile ?? state.profile)
                                        .copyWith(
                                          username: UsernameFormInput.dirty(
                                            value,
                                          ),
                                        ),
                              ),
                            );
                          },
                          onImageSelected: () async {
                            getIt<ProfileBloc>().add(
                              ProfileEvent.dataChanged(
                                updatedProfile: state.profile.copyWith(
                                  selectedImage: await _selectImage(),
                                ),
                              ),
                            );
                          },
                        ),
                        BgContainerWidget(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 20.h,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'بيانات الاتصال',
                                    style: context.textTheme.titleLarge
                                        ?.copyWith(
                                          color: context.colorScheme.onSurface,
                                        ),
                                  ),
                                ],
                              ),
                              ProfilePhoneWidget(
                                profile: state.profile,
                                updatedProfile: state.updatedProfile,
                              ),
                              if (state.updatedProfile == null)
                                ContactFieldWidget(
                                  title: 'البريد الإلكتروني',
                                  value: state.profile.email ?? '',
                                  isEditing: state.updatedProfile != null,
                                  onChanged: (value) {
                                    getIt<ProfileBloc>().add(
                                      ProfileEvent.dataChanged(
                                        updatedProfile:
                                            (state.updatedProfile ??
                                                    state.profile)
                                                .copyWith(email: value),
                                      ),
                                    );
                                  },
                                ),
                              ContactFieldWidget(
                                title: 'كلمة المرور',
                                value: '******************',
                                showButton: true,
                                buttonText: 'تغير كلمة المرور',
                                onButtonPressed: () {
                                  NavigationService.pushNamed(
                                    context: context,
                                    routeName: ResetPassView.routeName,
                                  );
                                },
                              ),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 25,
                                runSpacing: 12,
                                children: [
                                  Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: FilledButton.icon(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: isSaveDisabled
                                            ? context.colorScheme.onSurface
                                                  .withValues(alpha: 0.12)
                                            : context.colorScheme.primary,
                                        foregroundColor: isSaveDisabled
                                            ? context.colorScheme.onSurface
                                            : null,
                                      ),
                                      onPressed: isSaveDisabled
                                          ? null
                                          : () {
                                              if (state.updatedProfile ==
                                                  null) {
                                                getIt<ProfileBloc>().add(
                                                  ProfileEvent.dataChanged(
                                                    updatedProfile:
                                                        state.profile,
                                                  ),
                                                );
                                                return;
                                              }
                                              getIt<ProfileBloc>().add(
                                                ProfileEvent.updateProfile(),
                                              );
                                            },
                                      icon: state.updatedProfile == null
                                          ? Icon(Icons.edit_rounded, size: 18.r)
                                          : Icon(
                                              Icons.check_rounded,
                                              size: 18.r,
                                            ),
                                      label:
                                          state
                                              .formzSubmissionStatus
                                              .isInProgress
                                          ? const CircularProgressIndicator()
                                          : Text(
                                              state.updatedProfile == null
                                                  ? 'تعديل'
                                                  : 'حفظ التغييرات',
                                              style:
                                                  context.textTheme.labelLarge,
                                            ),
                                    ),
                                  ),
                                  if (state.updatedProfile != null)
                                    OutlinedButton(
                                      onPressed: () {
                                        getIt<ProfileBloc>().add(
                                          const ProfileEvent.dataChanged(
                                            updatedProfile: null,
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'إلغاء',
                                        style: context.textTheme.labelLarge
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
          loading: (s) {
            getIt<ProfileBloc>().add(const ProfileEvent.getProfile());
            return const Center(child: CircularProgressIndicator());
          },
          failure: (state) {
            return CustomErrorWidget(
              message: state.apiErrorModel.message,
              onRetry: () =>
                  getIt<ProfileBloc>().add(const ProfileEvent.getProfile()),
              retryText: 'retry',
            );
          },
          orElse: () => const SizedBox(),
        );
      },
    );
  }
}
