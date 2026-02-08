import 'package:flutter/material.dart';

import '../../data/enums/app_tab.dart';
import '../../theme/app_colors.dart';

class GlobalNavigationBar extends StatelessWidget {
  final AppTab currentTab;
  final ValueChanged<AppTab> onTabSelected;

  const GlobalNavigationBar({
    super.key,
    required this.currentTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(color: AppColors.appBarBackground),
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: AppTab.values.map((tab) => _buildItem(tab)).toList(),
        ),
      ),
    );
  }

  Widget _buildItem(AppTab tab) {
    final selected = tab == currentTab;
    final color = selected ? AppColors.appBarForeground : Colors.grey.shade500;

    // Verwende Expanded, damit alle Tabs gleich viel Platz bekommen
    return Expanded(
      child: InkWell(
        onTap: () => onTabSelected(tab),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center, // mittig ausrichten
          children: [
            Icon(tab.icon, size: 26, color: color),
            const SizedBox(height: 2),
            Text(
              tab.label,
              textAlign: TextAlign.center, // Text mittig unter Icon
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
