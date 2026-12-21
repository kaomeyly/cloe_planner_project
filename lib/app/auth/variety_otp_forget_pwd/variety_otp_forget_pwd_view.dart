import 'package:cloe_planner_project/app/shared/themes/app_colors.dart';
import 'package:cloe_planner_project/widgets/custom_btn.dart';
import 'package:cloe_planner_project/widgets/fade_slide_in.dart';
import 'package:cloe_planner_project/widgets/keyboard_dismiss.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

part 'variety_otp_forget_pwd_binding.dart';
part 'variety_otp_forget_pwd_controller.dart';

class VarietyOtpForgetPwdView
    extends GetView<VarietyOtpForgetPwdViewController> {
  const VarietyOtpForgetPwdView({super.key});

  @override
  Widget build(BuildContext context) {
    return KeyboardDismiss(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.lightMode,
        appBar: AppBar(
          backgroundColor: AppColors.lightMode,
          elevation: 0,
          centerTitle: false,
          toolbarHeight: 60,
          leadingWidth: 40,
          // titleSpacing: 0,
          leading: IconButton(
            padding: EdgeInsets.symmetric(horizontal: 5),
            onPressed: Get.back,
            icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.black),
          ),
          // title: Text(
          //   "Verify Email",
          //   style: GoogleFonts.poppins(
          //     color: Colors.black,
          //     fontSize: 20,
          //     fontWeight: FontWeight.bold,
          //   ),
          // ),
        ),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            children: [
              SizedBox(height: 45),
              _buildHeader(),
              SizedBox(height: 40),
              FadeSlideIn(delayMs: 300, child: _OtpInputRow(length: 6)),
              SizedBox(height: 16),
              _buildExpiry(),
              SizedBox(height: 30),
              FadeSlideIn(
                delayMs: 450,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: CustomBtn(label: "Verify", onPressed: () {}),
                ),
              ),
              SizedBox(height: 24),
              _buildResendRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return FadeSlideIn(
      child: Column(
        children: [
          Image.asset(
            "assets/images/auth_image/email.png",
            width: 80,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 20),
          Text(
            "Check your email",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              height: 1.1,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "We sent a 6-digit code to your email.\nEnter it below to continue.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark.withValues(alpha: 0.7),
              height: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpiry() {
    return Text(
      "Code expires in 04:59",
      style: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textlight,
      ),
    );
  }

  Widget _buildResendRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the code? ",
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.textlight,
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            "Resend",
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppColors.accent,
            ),
          ),
        ),
      ],
    );
  }
}

class _OtpInputRow extends StatefulWidget {
  const _OtpInputRow({required this.length});

  final int length;

  @override
  State<_OtpInputRow> createState() => _OtpInputRowState();
}

class _OtpInputRowState extends State<_OtpInputRow> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  // Handles pasted / autofilled codes
  void _fillFromAutofill(String code) {
    final digits = code.replaceAll(RegExp(r'\D'), '');
    for (int i = 0; i < widget.length; i++) {
      _controllers[i].text = i < digits.length ? digits[i] : '';
    }
    if (digits.length >= widget.length) {
      FocusManager.instance.primaryFocus?.unfocus();
    } else if (digits.isNotEmpty) {
      _focusNodes[digits.length.clamp(0, widget.length - 1)].requestFocus();
    }
  }

  void _onChanged(String value, int index) {
    if (value.length > 1) {
      _fillFromAutofill(value);
      return;
    }
    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    final code = _controllers.map((c) => c.text).join();
    if (code.length == widget.length) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  OutlineInputBorder _border(Color color, [double width = 1.5]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(widget.length, (index) {
          return Container(
            width: 50,
            height: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              // boxShadow: [
              //   BoxShadow(
              //     // color: AppColors.primary.withValues(alpha: 0.35),
              //     blurRadius: 14,
              //     offset: const Offset(0, 5),
              //   ),
              // ],
            ),
            child: TextField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              cursorColor: AppColors.primaryDark,
              autofillHints: index == 0 ? [AutofillHints.oneTimeCode] : null,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                if (index != 0) LengthLimitingTextInputFormatter(1),
              ],
              style: GoogleFonts.poppins(
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.85),
                contentPadding: EdgeInsets.zero,
                border: _border(Colors.transparent),
                enabledBorder: _border(
                  AppColors.primary.withValues(alpha: 0.6),
                ),
                focusedBorder: _border(AppColors.primaryDark, 2),
              ),
              onChanged: (value) => _onChanged(value, index),
            ),
          );
        }),
      ),
    );
  }
}
