import 'package:flutter/material.dart';
import 'package:super_ui/DesignSystem/colors.dart';

class PrimaryButton extends StatelessWidget {
  final void Function()? onPressed;
  final String buttonText;
  final TextStyle? buttonTextstyle;
  final bool? disabled;
  final bool? isLoading;
  final String? subText;
  final bool? isCompressed;
  final Color? color;
  final Color disabledColor;
  final bool? isCompact;
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.buttonText,
    this.disabled,
    this.isLoading,
    this.buttonTextstyle,
    this.subText,
    this.isCompressed,
    this.color,
    this.disabledColor = Colors.grey,
    this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    final isTight = isCompressed == true;
    return ElevatedButton(
      onPressed: disabled == true || isLoading == true ? () {} : onPressed,
      style: disabled == true
          ? ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              padding: EdgeInsets.all(isCompact == true ? 8 : 12),
              elevation: 0,
              backgroundColor: Color(0xffb6b7fe),
            )
          : ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              padding: EdgeInsets.all(isCompact == true ? 8 : 12),
              elevation: 0,
              backgroundColor: color ?? AppColors.primaryBlue,
            ),
      child: SizedBox(
        width: 1,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    buttonText,
                    style: buttonTextstyle,
                    textAlign: TextAlign.center,
                  ),
                  isLoading == true
                      ? Container(
                          margin: const EdgeInsets.only(left: 10),
                          width: isTight ? 13 : 15,
                          height: isTight ? 13 : 15,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 1.5,
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
              subText != null
                  ? Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Text(
                        subText.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.white70,
                          fontSize: isTight ? 12 : 14,
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
