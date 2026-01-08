import 'package:flutter/material.dart';

import '../theme/app_dimensions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.showBackButton = true,
    this.elevation = 0,
  });

  final Widget title;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool showBackButton;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: elevation,
      leading:
          leading ??
          (showBackButton && Navigator.of(context).canPop()
              ? const BackButton()
              : null),
      title: title,
      actions: actions,
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + AppDimensions.spacing4);
}

class SearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    required this.onSearch,
    this.hintText = 'Search',
    this.actions,
  });

  final ValueChanged<String> onSearch;
  final String hintText;
  final List<Widget>? actions;

  @override
  State<SearchAppBar> createState() => _SearchAppBarState();

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight + AppDimensions.spacing4);
}

class _SearchAppBarState extends State<SearchAppBar> {
  bool _isSearching = false;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: _isSearching
          ? TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: widget.hintText,
                border: InputBorder.none,
              ),
              onChanged: widget.onSearch,
            )
          : Text(widget.hintText),
      actions: _isSearching
          ? <Widget>[
              IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _controller.clear();
                  widget.onSearch('');
                  setState(() => _isSearching = false);
                },
              ),
            ]
          : <Widget>[
              ...(widget.actions ?? <Widget>[]),
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => setState(() => _isSearching = true),
              ),
            ],
    );
  }
}
