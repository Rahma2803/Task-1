import 'package:flutter/material.dart';
import 'package:evently/utities/conext_extentions.dart';

class ToggleButton extends StatelessWidget {
  final bool isLeftSelected;
  final VoidCallback onLeftTap;
  final VoidCallback onRightTap;

  final Widget leftSelectedChild;
  final Widget leftUnSelectedChild;

  final Widget rightSelectedChild;
  final Widget rightUnSelectedChild;

  final Color selectedBgColor;
  final Color unSelectedBgColor;

  final Color? borderColor;

  const ToggleButton({
    super.key,
    required this.isLeftSelected,
    required this.onLeftTap,
    required this.onRightTap,
    required this.leftSelectedChild,
    required this.leftUnSelectedChild,
    required this.rightSelectedChild,
    required this.rightUnSelectedChild,
    required this.selectedBgColor,
    required this.unSelectedBgColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: onLeftTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: context.h * 0.02,
              horizontal: context.w * (16 / 375),
            ),
            decoration: BoxDecoration(
              color: isLeftSelected ? selectedBgColor : unSelectedBgColor,
              borderRadius: BorderRadius.circular(8),
              border: borderColor == null ? null : Border.all(color: borderColor!, width: 1),
            ),
            child: isLeftSelected ? leftSelectedChild : leftUnSelectedChild,
          ),
        ),

        SizedBox(width: context.w * (10 / 375)),

        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: onRightTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: context.h * 0.02,
              horizontal: context.w * (16 / 375),
            ),
            decoration: BoxDecoration(
              color: !isLeftSelected ? selectedBgColor : unSelectedBgColor,
              borderRadius: BorderRadius.circular(8),
              border: borderColor == null ? null : Border.all(color: borderColor!, width: 1),
            ),
            child: !isLeftSelected ? rightSelectedChild : rightUnSelectedChild,
          ),
        ),
      ],
    );
  }
}
