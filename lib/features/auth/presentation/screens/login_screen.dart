import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/font_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/routes/routes.dart';
import 'package:ecommerce_app/core/utils/validator.dart';
import 'package:ecommerce_app/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce_app/core/widgets/custom_text_field.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signIn_request.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/signin_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/manger/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen();

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: BlocProvider(
        create: (context) => AuthBloc(),

        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthLoading) {
              Center(child: CircularProgressIndicator());
            }

            if (state is AuthSuccess) {
              Navigator.pushReplacementNamed(context,Routes.home);
            }

            if (state is AuthFailed) {
              SnackBar(content: Text(state.error));
            }

          },
          builder: (context, state) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.all(Insets.s20.sp),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: Sizes.s40.h,
                        ),
                        Center(child: SvgPicture.asset(SvgAssets.route)),
                        SizedBox(
                          height: Sizes.s40.h,
                        ),
                        Text(
                          'Welcome Back To Route',
                          style: getBoldStyle(color: ColorManager.white)
                              .copyWith(fontSize: FontSize.s24),
                        ),
                        Text(
                          'Please sign in with your mail',
                          style: getLightStyle(color: ColorManager.white)
                              .copyWith(fontSize: FontSize.s16),
                        ),
                        SizedBox(
                          height: Sizes.s50.h,
                        ),
                        CustomTextField(
                          backgroundColor: ColorManager.white,
                          hint: 'enter your email',
                          label: 'Email',
                          textInputType: TextInputType.emailAddress,
                          validation: Validator.validateEmail,
                          controller: _emailController,
                        ),
                        SizedBox(
                          height: Sizes.s28.h,
                        ),
                        CustomTextField(
                          hint: 'enter your password',
                          backgroundColor: ColorManager.white,
                          label: 'Password',
                          validation: Validator.validatePassword,
                          isObscured: true,
                          textInputType: TextInputType.text,
                          controller: _passwordController,
                        ),
                        SizedBox(
                          height: Sizes.s8.h,
                        ),
                        Row(
                          children: [
                            const Spacer(),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                'Forget password?',
                                style: getMediumStyle(color: ColorManager.white)
                                    .copyWith(fontSize: FontSize.s18),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Sizes.s60.h,
                        ),
                        Center(
                          child: SizedBox(
                            child: CustomElevatedButton(
                              label: 'Login',
                              backgroundColor: ColorManager.white,
                              isStadiumBorder: false,
                              textStyle: getBoldStyle(
                                color: ColorManager.primary,
                                fontSize: FontSize.s18,
                              ),
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                              var data=     SignInRequest(email: _emailController.text,password: _passwordController.text);
                                  context.read<AuthBloc>().add(SignInEvent(data))  ;

                                }
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Don’t have an account?',
                              style: getSemiBoldStyle(color: ColorManager.white)
                                  .copyWith(fontSize: FontSize.s16),
                            ),
                            SizedBox(
                              width: Sizes.s8.w,
                            ),
                            GestureDetector(
                              onTap: () =>
                                  Navigator.of(context)
                                      .pushReplacementNamed(Routes.register),
                              child: Text(
                                'Create Account',
                                style: getSemiBoldStyle(
                                    color: ColorManager.white)
                                    .copyWith(fontSize: FontSize.s16),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
