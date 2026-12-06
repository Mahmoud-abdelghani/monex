import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';

class ReadyToCompleteLabel extends StatelessWidget {
  const ReadyToCompleteLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.check_circle_rounded,
          size: ScreenSize.height * 0.019,
          color: HomePalette.income,
        ),
        SizedBox(width: ScreenSize.width * 0.015),
        Flexible(
          child: Text(
            'Ready to complete this goal',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: ScreenSize.height * 0.0148,
              fontWeight: FontWeight.w700,
              color: HomePalette.income,
            ),
          ),
        ),
      ],
    );
  }
}
