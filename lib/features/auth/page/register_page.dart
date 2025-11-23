import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/helper/navigtor_method.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_assets.dart';
import 'package:todooo/core/utils/app_paddings.dart';
// import 'package:todooo/core/utils/app_validator.dart';
import 'package:todooo/core/widgets/custom_text_input_field.dart';
import 'package:todooo/core/widgets/image_manager/image_manager_view.dart';
import 'package:todooo/features/auth/cubit/register_cubit/register_cubit.dart';
import 'package:todooo/features/auth/cubit/register_cubit/register_state.dart';
import 'package:todooo/features/auth/page/widgets/line_in_last_auth_widget.dart';
import 'package:todooo/features/home/page/home.dart';
import 'package:todooo/features/home/page/home_page.dart';
import '../../../core/helper/app_validator.dart';
import '../../../core/widgets/main_button.dart';
import 'login_page.dart';
import 'widgets/image_top_auth_widget.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Builder(
            builder: (context) {
              return Column(
                children: [
                  // ImageTopAuth(),
                  ImageManagerView(
                    onImagePicked: (image) =>
                        RegisterCubit.get(context).image = image,
                    imageBuilder: (image) {
                      return ImageTopAuth(image: FileImage(File(image.path)));
                    },
                    defaultBuilder: ImageTopAuth(),
                  ),
                  SizedBox(height: 23.h),
                  Padding(
                    padding: AppPaddings.defaultHomePadding,
                    child: Builder(
                      builder: (context) {
                        return BlocConsumer<RegisterCubit, RegisterState>(
                          listener: (context, state) {
                            if (state is RegisterSuccessState) {
                              // Navigate to home page on success
                              AppNavigator.navigateTo(
                                context,
                                HomePage(
                                  userModel: state.userModel,
                                  username: state.userModel.username,
                                ),
                                type: NavigatorType.pushReplacement,
                              );
                            } else if (state is RegisterErrorState) {
                              // Show error message
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.error)),
                              );
                            }
                          },
                          builder: (context, state) {
                            var cubit = RegisterCubit.get(context);
                            return Form(
                              key: cubit.formKey,
                              child: Column(
                                children: [
                                  CustomTextInputField(
                                    validator: AppValidator.validateUsername,
                                    hintText: TranslationKeys.username,
                                    // hintText: TranslationKeys.username,
                                    prefixIconPath: SvgPicture.asset(
                                      AppAssets.profileIcon,
                                    ),
                                    controller: cubit.usernameController,
                                  ),
                                  SizedBox(height: 10.h),
                                  CustomTextInputField(
                                    validator: AppValidator.validateEmail,
                                    hintText: TranslationKeys.email,
                                    // hintText: TranslationKeys.username,
                                    prefixIconPath: SvgPicture.asset(
                                      AppAssets.profileIcon,
                                    ),
                                    controller: cubit.emailController,
                                  ),
                                  SizedBox(height: 10.h),
                                  CustomTextInputField(
                                    validator: AppValidator.validatePassword,
                                    obscureText: cubit.passwordSecure,
                                    hintText: TranslationKeys.password,
                                    prefixIconPath: SvgPicture.asset(
                                      AppAssets.keyIcon,
                                    ),
                                    suffixIconPath: IconButton(
                                      onPressed: () {
                                        cubit.changePasswordVisibility();
                                      },
                                      icon: SvgPicture.asset(
                                        cubit.passwordSecure
                                            ? AppAssets.unlockIcon
                                            : AppAssets.lockIcon,
                                      ),
                                    ),
                                    controller: cubit.passwordController,
                                  ),
                                  SizedBox(height: 10.h),
                                  CustomTextInputField(
                                    validator: (value) =>
                                        AppValidator.validateConfirmPassword(
                                          value,
                                          cubit.passwordController.text,
                                        ),
                                    obscureText: cubit.confirmPasswordSecure,
                                    hintText: TranslationKeys.confirmPassword,
                                    prefixIconPath: SvgPicture.asset(
                                      AppAssets.keyIcon,
                                    ),
                                    suffixIconPath: IconButton(
                                      onPressed: () {
                                        cubit.changeConfirmPasswordVisibility();
                                      },
                                      icon: SvgPicture.asset(
                                        cubit.confirmPasswordSecure
                                            ? AppAssets.unlockIcon
                                            : AppAssets.lockIcon,
                                      ),
                                    ),
                                    controller: cubit.confirmPasswordController,
                                  ),
                                  SizedBox(height: 23.h),
                                  (state is RegisterLoadingState)
                                      ? const CircularProgressIndicator()
                                      : MainButton(
                                          onTap: () {
                                            cubit.onRegisterPressed();
                                            print("submit");
                                            // navigateTo(context, const HomePage());
                                          },
                                          title: TranslationKeys.register,
                                        ),
                                  SizedBox(height: 23.h),
                                  LineInLastAuth(
                                    text: TranslationKeys.alreadyHaveAccount,
                                    textIcon: TranslationKeys.login,
                                    onTap: () {
                                      AppNavigator.navigateTo(
                                        context,
                                        const LoginPage(),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
