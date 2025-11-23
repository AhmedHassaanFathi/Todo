import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/translation/translation_keys.dart';
import 'package:todooo/core/widgets/custom_text_input_field.dart';
import 'package:todooo/features/setting/page/widgets/flag_cover_widget.dart';

class UpdateProfilePage extends StatelessWidget {
  final String initialName;
  const UpdateProfilePage({super.key, required this.initialName});

  @override
  Widget build(BuildContext context) {
    final TextEditingController usernameController = TextEditingController(text: initialName);
    return Scaffold(
      body: Column(
        children: [
          FlagCover(),
          SizedBox(height: 25.h),
          CustomTextInputField(
            controller: usernameController,
            hintText: TranslationKeys.username,
          ),
        ],
      ),
    );
  }
}
