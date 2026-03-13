import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stockmarkettask/Screens/dashboard.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';
import 'package:stockmarkettask/Utils/text_helper.dart';
import 'package:stockmarkettask/widgets/common_text_form_field.dart';

import '../widgets/common_elevated_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _globalKey = GlobalKey();
  final TextEditingController _userNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: _globalKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CommonTextFormField(
                labelText: TextHelper.userNameLabelText,
                controller: _userNameController,
                titleText: TextHelper.userName,
                hintText: TextHelper.userNameHintText,
                textInputType: TextInputType.number,
                textInputAction: TextInputAction.done,
                textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return TextHelper.userNameWarningText;
                  } else if (value != TextHelper.zero) {
                    return TextHelper.userNameId;
                  }

                  return null;
                },
                onChanged: (value) {
                  setState(() {
                    _userNameController.text = value;
                  });
                  return null;
                },
              ),
              SizedBox(height: 16,),

              CommonElevatedButton(
                onTap: () {
                  if (_globalKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Dashboard()),
                    );
                  }
                },
                labelText: TextHelper.submit,
                bgColor: ColorHelper.teal,
                width: .3,
                height: .05,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
