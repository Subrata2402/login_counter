import 'package:flutter/material.dart';
import 'package:login_counter/constants/app_theme.dart';
import 'package:login_counter/widgets/counter/counter_action_button.dart';

class CounterActionsRow extends StatelessWidget {
  final VoidCallback onDecrement;
  final VoidCallback onReset;
  final VoidCallback onIncrement;

  const CounterActionsRow({
    super.key,
    required this.onDecrement,
    required this.onReset,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CounterActionButton(
          onPressed: onIncrement,
          icon: Icons.add_rounded,
          label: 'Increment',
          color: AppColors.success,
          shadowColor: AppColors.success.withValues(alpha: 0.3),
        ),
        const SizedBox(width: 24),
        CounterActionButton(
          onPressed: onDecrement,
          icon: Icons.remove_rounded,
          label: 'Decreament',
          color: AppColors.error,
          shadowColor: AppColors.error.withValues(alpha: 0.3),
        ),
        const SizedBox(width: 24),
        CounterActionButton(
          onPressed: onReset,
          icon: Icons.refresh_rounded,
          label: 'Reset',
          color: AppColors.warning,
          shadowColor: AppColors.warning.withValues(alpha: 0.3),
        ),
      ],
    );
  }
}
