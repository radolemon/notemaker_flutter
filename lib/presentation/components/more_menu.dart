import 'package:flutter/material.dart';
import '../../application/controllers/settings_controller.dart';
import '../../application/controllers/stats_controller.dart';

class MoreMenu extends StatelessWidget {
  final SettingsController settingsController;
  final StatsController statsController;

  const MoreMenu({
    super.key,
    required this.settingsController,
    required this.statsController,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'settings', child: Text('設定')),
        const PopupMenuItem(value: 'stats', child: Text('統計')),
      ],
      onSelected: (value) {
        if (value == 'settings') {
          // 設定画面へ遷移（あとで実装）
        } else if (value == 'stats') {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('統計'),
              content: Text(
                  '合計文字数: ${statsController.totalCharacters}\n'
                  '起動時間: ${statsController.runningTime.inSeconds}秒'),
            ),
          );
        }
      },
    );
  }
}
