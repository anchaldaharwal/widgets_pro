import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType inputType;
  final IconData? prefixIcon;
  final Widget? suffix;
  final bool obscure;
  final bool isPhone;
  final bool isEmail;
  final int? maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.inputType = TextInputType.text,
    this.prefixIcon,
    this.suffix,
    this.obscure = false,
    this.isPhone = false,
    this.isEmail = false,
    this.maxLines = 1,
  });

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: 1.4),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cyan = Colors.cyan[800]!;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, offset: Offset(0, 2), blurRadius: 6),
        ],
      ),
      padding: const EdgeInsets.all(6),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        obscureText: obscure,
        maxLines: maxLines,
        cursorColor: cyan,
        inputFormatters: isPhone ? [FilteringTextInputFormatter.digitsOnly] : null,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFF3F3F3), // light grey (near white)
          labelText: label,
          hintText: hint,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: cyan) : null,
          suffixIcon: suffix,
          labelStyle: TextStyle(color: cyan, fontWeight: FontWeight.w600, fontSize: 14),
          hintStyle: TextStyle(color: Colors.grey.shade600),
          enabledBorder: _border(Colors.grey.shade500),
          focusedBorder: _border(cyan),
          errorBorder: _border(Colors.red),
          focusedErrorBorder: _border(Colors.redAccent),
          border: _border(Colors.grey.shade400),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return "$label is required";
          if (isEmail) {
            final ok = RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$").hasMatch(value.trim());
            if (!ok) return "Enter a valid email";
          }
          if (isPhone) {
            final digits = value.trim();
            if (digits.length < 7 || digits.length > 15) return "Enter a valid phone";
          }
          return null;
        },
      ),
    );
  }
}
