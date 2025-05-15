import 'package:egyptus/features/auth_feature/widgets/initialize_border.dart';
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
  });

  final Function(String?)? onSaved;
  final String hintext;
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
      children: [
        TextFormField(
          style: TextStyle(color: Colors.white),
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
            hintStyle: TextStyle(color: Color(0xffEBD778)),
            suffixIcon: widget.isDropIconButton
                ? DropdownButtonHideUnderline(
                    child: DropdownButton(
                        icon: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                        items: widget.dropItem!
                            .map((item) => DropdownMenuItem(
                                value: item, child: Text(item)))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value.toString();
                          });
                        }))
                : widget.isPassword
                    ? IconButton(
                        onPressed: _toggleObscureText,
                        icon: Icon(
                            _isObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.white),
                      )
                    : Icon(widget.icon, color: Colors.white),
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
