import 'dart:html' as html; // Only included for web

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CommonAppBarWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onBack;

  const CommonAppBarWrapper({
    super.key,
    required this.child,
    this.onBack,
  });

  @override
  State<CommonAppBarWrapper> createState() => _CommonAppBarWrapperState();
}

class _CommonAppBarWrapperState extends State<CommonAppBarWrapper> {
  @override
  void initState() {
    super.initState();

    // Add browser back handler for web
    if (kIsWeb) {
      html.window.onPopState.listen((event) {
        _onBackPressed();
      });
    }
  }

  Future<bool> _onBackPressed() async {
    if (widget.onBack != null) {
      widget.onBack!();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: widget.child,
    );
  }
}

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onBack;
  final TextStyle? textStyle;

  const CommonAppBar({
    super.key,
    this.title,
    this.onBack,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          if (onBack != null) {
            onBack!();
          } else {
            Navigator.maybePop(context);
          }
        },
      ),
      title: Text(
        title ?? "",
        style: textStyle ?? TextStyle(color: Colors.black),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
