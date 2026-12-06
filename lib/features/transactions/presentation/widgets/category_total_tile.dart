import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/category_total.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/widgets/category_icon.dart';

class CategoryTotalTile extends StatelessWidget {
  final CategoryTotal item;

  const CategoryTotalTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.012),
      child: Row(
        children: [
          CategoryIcon(assetPath: item.category.iconPath),
          SizedBox(width: ScreenSize.width * 0.03),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.category.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.0178,
                          fontWeight: FontWeight.w700,
                          color: HomePalette.textDark,
                        ),
                      ),
                    ),
                    SizedBox(width: ScreenSize.width * 0.02),
                    Flexible(
                      child: Text(
                        AmountFormatter.money(item.total),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.0165,
                          fontWeight: FontWeight.w700,
                          color: HomePalette.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenSize.height * 0.008),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(ScreenSize.height),
                        child: LinearProgressIndicator(
                          value: (item.percent / 100).clamp(0.0, 1.0),
                          minHeight: ScreenSize.height * 0.008,
                          backgroundColor: HomePalette.track,
                          valueColor: AlwaysStoppedAnimation<Color>(item.color),
                        ),
                      ),
                    ),
                    SizedBox(width: ScreenSize.width * 0.03),
                    SizedBox(
                      width: ScreenSize.width * 0.12,
                      child: Text(
                        TransactionFormatters.percent(item.percent),
                        textAlign: TextAlign.end,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: ScreenSize.height * 0.0148,
                          fontWeight: FontWeight.w700,
                          color: item.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
