import 'package:flutter/material.dart';
import 'empty_state_widget.dart';

/// Giữ tên cũ để product_list_page và cart_page không phải sửa.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      icon: icon,
      title: title,
      description: description,
      buttonText: actionLabel,
      onPressed: onAction,
    );
  }
}
