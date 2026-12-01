import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController textController;
  final String type;
  final String? errorText;
  final String hintText;
  final bool suffix;
  final bool prefix;
  final String? prefixIcon;
  final bool? obSecure;
  final bool? readonly;
  final Function(String)? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final bool? errorColor;

  const CustomTextField({
    super.key,
    required this.textController,
    required this.hintText,
    required this.type,
    required this.suffix,
    required this.prefix,
    this.prefixIcon,
    this.obSecure,
    this.readonly,
    this.errorText,
    this.onTap,
    this.inputFormatters,
    this.errorColor,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool obSecure;

  @override
  void initState() {
    super.initState();
    obSecure = widget.obSecure ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: widget.onTap,
      readOnly: widget.readonly ?? false,
      controller: widget.textController,
      cursorColor: black101010Color,
      inputFormatters: widget.inputFormatters,
      textInputAction: TextInputAction.done,
      keyboardType:
          widget.type == "time"
              ? TextInputType.datetime
              : widget.type == "number"
              ? TextInputType.number
              : widget.type == "email"
              ? TextInputType.emailAddress
              : TextInputType.text,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          fontWeight: normal,
          fontSize: mediumFont,
          color: widget.readonly == true ? greys777777Color : black000000Color,
        ),
      ),
      decoration: InputDecoration(
        helperText: widget.errorText ?? "",
        helperStyle: const TextStyle(color: Colors.red),
        filled: true,
        fillColor: whiteFFFFFFColor,
        hintText: widget.hintText,
        hintStyle: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontWeight: normal,
            fontSize: smallFont,
            color:
                widget.errorColor == true ? redE74C3CColor : greys777777Color,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 0.0,
          horizontal: 12.0,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                widget.errorColor == true
                    ? redE74C3CColor
                    : greyWhiteE7DFDFColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                widget.errorColor == true
                    ? redE74C3CColor
                    : greyWhiteE7DFDFColor,
          ),
        ),
        suffixIcon:
            widget.suffix
                ? InkWell(
                  onTap: () {
                    setState(() {
                      obSecure = !obSecure;
                    });
                  },
                  child:
                      obSecure
                          ? SvgPicture.asset(
                            "$svgAssetsBasePath/eye_off.svg",
                            fit: BoxFit.scaleDown,
                            colorFilter: const ColorFilter.mode(
                              greyDark828282Color,
                              BlendMode.srcIn,
                            ),
                            height: 20,
                            width: 20,
                          )
                          : const Icon(
                            Icons.remove_red_eye_sharp,
                            size: extraLargeFont,
                            color: greyDark828282Color,
                          ),
                )
                : null,
        prefixIcon:
            widget.prefix
                ? SvgPicture.asset(
                  widget.prefixIcon ?? "",
                  fit: BoxFit.scaleDown,
                  colorFilter: ColorFilter.mode(
                    widget.errorColor == true
                        ? redE74C3CColor
                        : greys777777Color,
                    BlendMode.srcIn,
                  ),
                )
                : null,
      ),
      obscureText: obSecure,
    );
  }
}

class CustomNumberField extends StatefulWidget {
  final TextEditingController textController;
  final String type;
  final String? errorText;
  final String hintText;
  final int? maxLength;
  final bool suffix;
  final bool prefix;
  final String? prefixIcon;
  final bool? obSecure;
  final bool? readonly;
  final Function()? onTap;
  final bool? errorColor;

  const CustomNumberField({
    super.key,
    required this.textController,
    required this.hintText,
    required this.type,
    required this.suffix,
    required this.prefix,
    this.prefixIcon,
    this.obSecure,
    this.readonly,
    this.errorText,
    this.onTap,
    this.maxLength,
    this.errorColor,
  });

  @override
  State<CustomNumberField> createState() => _CustomNumberFieldState();
}

class _CustomNumberFieldState extends State<CustomNumberField> {
  late bool obSecure;

  @override
  void initState() {
    super.initState();
    obSecure = widget.obSecure ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      onTap: widget.onTap,
      maxLength: widget.maxLength ?? 14,
      readOnly: widget.readonly ?? false,
      controller: widget.textController,
      cursorColor: black101010Color,
      keyboardType: const TextInputType.numberWithOptions(
        signed: true,
        decimal: false,
      ),
      textInputAction: TextInputAction.done,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          fontWeight: normal,
          fontSize: mediumFont,
          color: widget.readonly == true ? greys777777Color : black000000Color,
        ),
      ),
      decoration: InputDecoration(
        counterStyle: const TextStyle(height: double.minPositive),
        counterText: "",
        helperText: widget.errorText ?? "",
        helperStyle: const TextStyle(color: Colors.red),
        filled: true,
        fillColor: whiteFFFFFFColor,
        hintText: widget.hintText,
        hintStyle: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontWeight: normal,
            fontSize: smallFont,
            color:
                widget.errorColor == true ? redE74C3CColor : greys777777Color,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 0.0,
          horizontal: 12.0,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                widget.errorColor == true
                    ? redE74C3CColor
                    : greyWhiteE7DFDFColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                widget.errorColor == true
                    ? redE74C3CColor
                    : greyWhiteE7DFDFColor,
          ),
        ),
        suffixIcon:
            widget.suffix
                ? InkWell(
                  onTap: () {
                    setState(() {
                      obSecure = !obSecure;
                    });
                  },
                  child:
                      obSecure
                          ? SvgPicture.asset(
                            "$svgAssetsBasePath/eye_off.svg",
                            fit: BoxFit.scaleDown,
                            colorFilter: const ColorFilter.mode(
                              greyDark828282Color,
                              BlendMode.srcIn,
                            ),
                            height: 20,
                            width: 20,
                          )
                          : const Icon(
                            Icons.remove_red_eye_sharp,
                            size: extraLargeFont,
                            color: greyDark828282Color,
                          ),
                )
                : null,
        prefixIcon:
            widget.prefix
                ? SvgPicture.asset(
                  widget.prefixIcon ?? "",
                  fit: BoxFit.scaleDown,
                  colorFilter: ColorFilter.mode(
                    widget.errorColor == true
                        ? redE74C3CColor
                        : lightGrey757575Color,
                    BlendMode.srcIn,
                  ),
                )
                : null,
      ),
      obscureText: obSecure,
    );
  }
}
