import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:todooo/core/helper/navigtor_method.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/utils/app_paddings.dart';
import 'package:todooo/core/widgets/image_manager/image_manager_view.dart';
import 'package:todooo/features/auth/cubit/login_cubit/login_cubit.dart';
import 'package:todooo/features/auth/cubit/register_cubit/register_cubit.dart';
import 'package:todooo/features/auth/page/register_page.dart';
import 'package:todooo/features/home/page/home.dart';

import '../../../core/utils/app_assets.dart';
import '../../../core/widgets/main_button.dart';
import '../../home/page/home_page.dart';
import '../../../core/widgets/custom_text_input_field.dart';
import '../cubit/login_cubit/login_state.dart';
import 'widgets/image_top_auth_widget.dart';
import 'widgets/line_in_last_auth_widget.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccessState) {
              // // Navigate to home page on success
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => HomePage(userModel: state.userModel),
              //   ),
              // );

              AppNavigator.navigateTo(
                context,
                HomePage(
                  userModel: state.userModel,
                  username: state.userModel.username,
                ),
                type: NavigatorType.pushReplacement,
              );
              // Navigator.pushReplacement(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => HomePage(user: state.userModel),
              //   ),
              // );
            } else if (state is LoginErrorState) {
              // Show error message
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          builder: (context, state) {
            var cubit = LoginCubit.get(context);
            return SingleChildScrollView(
              child: Column(
                children: [
                  // ImageTopAuth(),
                  ImageManagerView(
                    onImagePicked: (image) =>
                        LoginCubit.get(context).image = image,
                    imageBuilder: (image) {
                      return ImageTopAuth(image: FileImage(File(image.path)));
                    },
                    defaultBuilder: ImageTopAuth(),
                  ),
                  SizedBox(height: 23.h),
                  Padding(
                    padding: AppPaddings.defaultHomePadding,
                    child: Form(
                      key: cubit.formKey,
                      child: Column(
                        children: [
                          CustomTextInputField(
                            hintText: TranslationKeys.email,
                            prefixIconPath: SvgPicture.asset(
                              AppAssets.profileIcon,
                            ),
                            controller: LoginCubit.get(context).emailController,
                          ),
                          SizedBox(height: 10.h),
                          CustomTextInputField(
                            controller: LoginCubit.get(
                              context,
                            ).passwordController,
                            obscureText: LoginCubit.get(context).passwordSecuer,
                            hintText: TranslationKeys.password,
                            prefixIconPath: SvgPicture.asset(AppAssets.keyIcon),
                            suffixIconPath: IconButton(
                              onPressed: () {
                                LoginCubit.get(
                                  context,
                                ).togglePasswordVisibility();
                              },
                              icon: SvgPicture.asset(
                                LoginCubit.get(context).passwordSecuer
                                    ? AppAssets.unlockIcon
                                    : AppAssets.lockIcon,
                              ),
                            ),
                          ),
                          SizedBox(height: 23.h),
                          (state is LoginLoadingState)
                              ? const Center(child: CircularProgressIndicator())
                              : MainButton(
                                  onTap: () {
                                    cubit.onLoginPressed();
                                  },
                                  title: TranslationKeys.login,
                                ),
                          SizedBox(height: 24.h),
                          LineInLastAuth(
                            text: TranslationKeys.dontHaveAccount,
                            textIcon: TranslationKeys.register,
                            onTap: () {
                              AppNavigator.navigateTo(
                                context,
                                const RegisterPage(),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
