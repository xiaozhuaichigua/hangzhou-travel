import 'package:flutter/material.dart';

/// 双语文本组件：上方中文、下方韩文，自动区分样式
class BilingualText extends StatelessWidget {
  final String zhText; // 中文内容
  final String koText; // 韩文内容
  final TextStyle? zhStyle;
  final TextStyle? koStyle;

  const BilingualText({
    super.key,
    required this.zhText,
    required this.koText,
    this.zhStyle,
    this.koStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 中文：稍大、深色
        Text(
          zhText,
          style: zhStyle ??
              const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                height: 1.5,
              ),
        ),
        const SizedBox(height: 4),
        // 韩文：稍小、浅灰
        Text(
          koText,
          style: koStyle ??
              const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                height: 1.4,
              ),
        ),
      ],
    );
  }
}