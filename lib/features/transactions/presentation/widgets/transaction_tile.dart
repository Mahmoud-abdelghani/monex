import 'package:flutter/material.dart';
import 'package:monex/core/screen_size.dart';
import 'package:monex/features/home/presentation/utils/amount_formatter.dart';
import 'package:monex/features/home/presentation/utils/home_palette.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_formatters.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_item.dart';
import 'package:monex/features/transactions/presentation/utils/transaction_type.dart';
import 'package:monex/features/transactions/presentation/widgets/category_icon.dart';

class TransactionTile extends StatelessWidget {
  final TransactionItem item;
  final Widget? trailing;

  const TransactionTile({super.key, required this.item, this.trailing});

  @override
  Widget build(BuildContext context) {
    final hasMethod = item.method.trim().isNotEmpty;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenSize.height * 0.012),
      child: Row(
        children: [
          CategoryIcon(assetPath: item.category.iconPath),
          SizedBox(width: ScreenSize.width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0185,
                    fontWeight: FontWeight.w700,
                    color: HomePalette.textDark,
                  ),
                ),
                SizedBox(height: ScreenSize.height * 0.003),
                Text(
                  '${item.category.name} \u00B7 ${TransactionFormatters.date(item.date)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: ScreenSize.height * 0.0138,
                    color: HomePalette.textGrey,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: ScreenSize.width * 0.02),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ScreenSize.width * 0.34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${item.type.amountSign}${AmountFormatter.money(item.amount)}',
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.0172,
                      fontWeight: FontWeight.w800,
                      color: item.type.amountColor,
                    ),
                  ),
                ),
                if (hasMethod) ...[
                  SizedBox(height: ScreenSize.height * 0.003),
                  Text(
                    item.method,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: ScreenSize.height * 0.0138,
                      color: HomePalette.textGrey,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
