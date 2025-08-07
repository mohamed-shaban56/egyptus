import 'package:egyptus/auth/widgets/initialize_border.dart';
import 'package:egyptus/core/utliz/app_styls.dart';

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextFormfild extends StatefulWidget {
  CustomTextFormfild({
    super.key,
    this.onSaved,
    this.confirmpassword,
    this.controller,
    this.password,
    required this.hintext,
    this.isDropIconButton = false,
    this.dropItem,
    this.icon,
    this.isPassword = false,
    this.keyBoardType = TextInputType.text,
    this.onIconPressed,
    required this.title,
  });

  final Function(String?)? onSaved;
  final String hintext;
  final String title;
  final IconData? icon;
  bool isPassword;
  bool isDropIconButton;
  final TextInputType? keyBoardType;
  final VoidCallback? onIconPressed;
  final String? confirmpassword, password;
  List<String>? dropItem;
  TextEditingController? controller = TextEditingController();
  @override
  State<CustomTextFormfild> createState() => CustomTextFormfildState();
}

class CustomTextFormfildState extends State<CustomTextFormfild> {
  late bool _isObscured;
  String? selectedValue;
  @override
  void initState() {
    super.initState();
    _isObscured = widget.isPassword; // تعيين الحالة الأولية
  }

  void _toggleObscureText() {
    setState(() {
      _isObscured = !_isObscured; // عكس الحالة
    });
  }

  String? getSelectedvalue() => selectedValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            widget.title,
            style: AppStyles.poppinsRegular16,
          ),
        ),
        SizedBox(
          height: 5,
        ),
        TextFormField(
          textAlign: TextAlign.start,
          style: TextStyle(color: Colors.black),
          controller: widget.controller,
          onSaved: widget.onSaved,
          validator: (value) {
            if (widget.hintext == 'Sex' || widget.hintext == 'Nationality') {
              return null;
            }
            if (value == null || value.isEmpty) {
              return 'this fild is required';
            }

            return null;
          },
          obscureText: _isObscured,
          keyboardType: widget.keyBoardType,
          decoration: InputDecoration(
            hintText: selectedValue ?? widget.hintext,
            hintStyle: TextStyle(color: Colors.black),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: _toggleObscureText,
                    icon: Icon(
                        _isObscured ? Icons.visibility_off : Icons.visibility,
                        color: Colors.black),
                  )
                : SizedBox.shrink(),
            prefixIcon: Icon(
              widget.icon,
              color: Colors.black,
            ),
            enabledBorder: initializeBorder(),
            focusedBorder: initializeBorder(),
            border: initializeBorder(),
          ),
        ),
        const SizedBox(
          height: 15,
        ),
      ],
    );
  }
}
