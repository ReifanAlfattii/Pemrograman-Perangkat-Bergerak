import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class CounterCard extends StatelessWidget {
  const CounterCard({
    super.key,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    required this.onReset,
  });

  final int value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Interactive Counter',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '$value',
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _CounterButton(
                  icon: Icons.remove,
                  tooltip: 'Decrease',
                  // Null disables the button, so the value never goes below 0.
                  onPressed: value > 0 ? onDecrement : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CounterButton(
                  icon: Icons.add,
                  tooltip: 'Increase',
                  onPressed: onIncrement,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CounterButton(
                  icon: Icons.refresh,
                  tooltip: 'Reset',
                  onPressed: value > 0 ? onReset : null,
                  light: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  const _CounterButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.light = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: light ? AppColors.tint : AppColors.primary,
          foregroundColor: light ? AppColors.primary : Colors.white,
          disabledBackgroundColor: AppColors.border.withValues(alpha: 0.6),
          disabledForegroundColor: AppColors.muted.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Icon(icon, size: 26, semanticLabel: tooltip),
      ),
    );
  }
}
