import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_theme.dart';

class TypingIndicator extends StatelessWidget {
  final List<String> typingUsers;

  const TypingIndicator({
    super.key,
    required this.typingUsers,
  });

  @override
  Widget build(BuildContext context) {
    if (typingUsers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Typing dots animation
          _buildTypingDots(context),

          const SizedBox(width: 12),

          // Typing text
          Flexible(
            child: Text(
              _getTypingText(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.2, end: 0);
  }

  Widget _buildTypingDots(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildDot(context, 0),
        const SizedBox(width: 4),
        _buildDot(context, 1),
        const SizedBox(width: 4),
        _buildDot(context, 2),
      ],
    );
  }

  Widget _buildDot(BuildContext context, int index) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300 + (index * 100)),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        shape: BoxShape.circle,
      ),
    )
        .animate()
        .scaleXY(
          begin: 1.0,
          end: 1.3,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        )
        .then()
        .scaleXY(
          begin: 1.3,
          end: 1.0,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
  }

  String _getTypingText() {
    switch (typingUsers.length) {
      case 1:
        return '${typingUsers.first} is typing...';
      case 2:
        return '${typingUsers.first} and ${typingUsers.last} are typing...';
      default:
        return '${typingUsers.length} people are typing...';
    }
  }
}
