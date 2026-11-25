import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'BuildThemeIconText.dart';
import 'ComponentE.dart';
import 'IconExpandedList.dart';


/*
enum SizeE { ssmall, small, medium, large }

enum AlignE { left, center, right }
*/

/// ComponentE4: improved, robust, documented and safer UI container.
/// Changes vs previous version:
///  - Defensive null-safety for `settings` and builder results
///  - Size -> spacing/font mapping to make `size` meaningful
///  - Safe handling of external `expansionNotifier` and internal state
///  - Avoids mutating widgets passed by the caller
///  - Safer ListView / Column handling and scroll behavior
///  - Removes assumptions (no `!` on nullable collections)
class ComponentE4 extends StatefulWidget {
  const ComponentE4({
    super.key,

    // content
    this.leading,
    this.title,
    this.subtitle,
    this.settings,
    this.children,

    // style
    this.size = SizeE.medium,
    this.align = AlignE.left,
    this.color,
    this.isBorder = true,
    this.isBorderChildren = true,
    this.heightChildren,
    this.isChildrenColumnOrListView = true,
    this.isNotFatherListView = false,
    this.isExpandedChildrenColumn = false,
    this.isExpandedChildren = true,

    // advanced builders for custom rendering
    this.getLeading,
    this.getTitle,
    this.getSubtitle,
    this.getSettings,

    this.getBackground,
    this.getFatherWidget,
    this.getFatherChildren,

    // expansion control
    this.onExpandedChanged,
    this.expansionNotifier, this.heightFather,
  });

  // content
  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final List<Widget>? settings;
  final List<Widget>? children;

  // style
  final SizeE size;
  final AlignE align;
  final Color? color;
  final bool isBorder;
  final bool isBorderChildren;
  final double? heightChildren;
  final double? heightFather;
  final bool isChildrenColumnOrListView;
  final bool isNotFatherListView;
  final bool isExpandedChildrenColumn;
  final bool isExpandedChildren;

  // builders
  final Widget Function(ColorScheme, TextStyle, IconThemeData)? getTitle;
  final Widget Function(ColorScheme, TextStyle, IconThemeData)? getLeading;
  final Widget Function(ColorScheme, TextStyle, IconThemeData)? getSubtitle;
  final List<Widget> Function(ColorScheme, TextStyle, IconThemeData)? getSettings;

  final Color Function(ColorScheme)? getBackground;
  final Widget Function(Widget)? getFatherWidget;
  final Widget Function(Widget)? getFatherChildren;

  // expansion control
  final ValueChanged<bool>? onExpandedChanged;
  final ValueNotifier<bool>? expansionNotifier;

  @override
  State<ComponentE4> createState() => _ComponentE4State();
}

class _ComponentE4State extends State<ComponentE4> {
  late bool _isExpandedChildren;
  ValueNotifier<bool>? _internalNotifier;

  @override
  void initState() {
    super.initState();
    _isExpandedChildren = widget.isExpandedChildren;

    // Prefer using external notifier if provided. Otherwise create an internal one.
    if (widget.expansionNotifier != null) {
      _internalNotifier = widget.expansionNotifier;
      // Initialize to match external notifier's value
      _isExpandedChildren = _internalNotifier!.value;
      _internalNotifier!.addListener(_onExternalToggle);
    } else {
      _internalNotifier = ValueNotifier<bool>(_isExpandedChildren);
    }
  }

  void _onExternalToggle() {
    final v = _internalNotifier?.value ?? _isExpandedChildren;
    if (v != _isExpandedChildren) {
      setState(() => _isExpandedChildren = v);
      widget.onExpandedChanged?.call(_isExpandedChildren);
    }
  }

  @override
  void didUpdateWidget(covariant ComponentE4 oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expansionNotifier != widget.expansionNotifier) {
      oldWidget.expansionNotifier?.removeListener(_onExternalToggle);
      if (widget.expansionNotifier != null) {
        _internalNotifier = widget.expansionNotifier;
        _internalNotifier!.addListener(_onExternalToggle);
        setState(() => _isExpandedChildren = _internalNotifier!.value);
      } else {
        // migrate to an internal notifier preserving current expanded state
        _internalNotifier = ValueNotifier<bool>(_isExpandedChildren);
      }
    }
  }

  @override
  void dispose() {
    if (widget.expansionNotifier != null) {
      widget.expansionNotifier!.removeListener(_onExternalToggle);
    } else {
      _internalNotifier?.dispose();
    }
    super.dispose();
  }

  ColorScheme getColorScheme(BuildContext context) {
    final theme = Theme.of(context);
    if (widget.color != null) {
      return ColorScheme.fromSeed(seedColor: widget.color!, brightness: theme.brightness);
    }
    return theme.colorScheme;
  }

  MainAxisAlignment getAlignMainAxis(AlignE align) {
    if (align == AlignE.left) return MainAxisAlignment.start;
    if (align == AlignE.center) return MainAxisAlignment.center;
    return MainAxisAlignment.end;
  }

  double get heightChildrenGet => widget.heightChildren ?? 200;

  bool isNotNull(List list) => list.any((i) => i != null);

  void _toggleExpanded() {
    setState(() {
      _isExpandedChildren = !_isExpandedChildren;
      _internalNotifier?.value = _isExpandedChildren;
    });
    widget.onExpandedChanged?.call(_isExpandedChildren);
  }

  // Map SizeE to a few useful metrics (fontScale, padding)
  double _fontScaleFor(SizeE s) {
    switch (s) {
      case SizeE.ssmall:
        return 0.85;
      case SizeE.small:
        return 0.95;
      case SizeE.medium:
        return 1.0;
      case SizeE.large:
        return 1.15;
    }
  }

  EdgeInsets _paddingFor(SizeE s) {
    switch (s) {
      case SizeE.ssmall:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 4);
      case SizeE.small:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 6);
      case SizeE.medium:
        return const EdgeInsets.symmetric(horizontal: 10, vertical: 8);
      case SizeE.large:
        return const EdgeInsets.symmetric(horizontal: 14, vertical: 10);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = getColorScheme(context);
    final isDark = colorScheme.brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final iconTheme = IconTheme.of(context);

    final sizeMinus = SizeE.values[(widget.size.index - 1).clamp(0, SizeE.values.length - 1)];

    final safeTextStyle = textTheme.bodyMedium ?? const TextStyle();
    final settingsFromBuilder = widget.getSettings?.call(colorScheme, safeTextStyle, iconTheme) ?? <Widget>[];
    final lengthGetSetting = settingsFromBuilder.length;

    final bool hasSettings = (widget.settings?.isNotEmpty ?? false) || settingsFromBuilder.isNotEmpty;
    final bool hasIconExpanded = (widget.settings?.any((w) => w is IconExpandedList) ?? false) || settingsFromBuilder.any((w) => w is IconExpandedList);

    Widget buildMainChild() {
      return _buildContainer(
        colorScheme: colorScheme,
        isDark: isDark,
        isBorder: widget.isBorder,
        padding: _paddingFor(widget.size),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: getAlignMainAxis(widget.align),
                    children: [
                      if (isNotNull([widget.leading, widget.getLeading]))
                        BuildThemeIconText.all2(
                          color: widget.color,
                          getChild2: widget.getLeading,
                          isIconText: true,
                          size: widget.size,
                          child: widget.leading,
                        ),

                      if (isNotNull([widget.leading, widget.getLeading]) && (isNotNull([widget.title, widget.getTitle]) || isNotNull([widget.subtitle, widget.getSubtitle])))
                        const SizedBox(width: 10),

                      if (isNotNull([widget.title, widget.getTitle]) || isNotNull([widget.subtitle, widget.getSubtitle]))
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            BuildThemeIconText.all2(
                              color: widget.color,
                              getChild2: widget.getTitle,
                              isIconText: false,
                              size: widget.size,
                              child: widget.title,
                            ),
                            BuildThemeIconText.all2(
                              color: widget.color,
                              size: sizeMinus,
                              getChild2: widget.getSubtitle,
                              isIconText: false,
                              child: widget.subtitle,
                            ),
                          ],
                        ),
                    ],
                  ),
                ),

                // settings
                if (hasSettings)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      for (var item in widget.settings ?? [])
                        BuildThemeIconText.all(
                          color: widget.color,
                          child: item,
                          isIconText: true,
                          size: sizeMinus,
                        ),

                      for (int cGet = 0; cGet < lengthGetSetting; cGet++)
                        BuildThemeIconText.all2(
                          color: widget.color,
                          getChild2: (c, t, i) => settingsFromBuilder[cGet],
                          isIconText: true,
                          size: widget.size,
                        ),

                      // explicit expand toggle if no IconExpandedList provided
                      if (!hasIconExpanded)
                        IconButton(
                          icon: Icon(_isExpandedChildren ? Icons.expand_less : Icons.expand_more),
                          onPressed: _toggleExpanded,
                        ),
                    ],
                  ),
              ],
            ),

            if ((widget.children?.isNotEmpty ?? false) && _isExpandedChildren)
              widget.getFatherChildren?.call(
                    _buildColumnOrListView(
                      isColumnOrListView: widget.isChildrenColumnOrListView,
                      colorScheme: colorScheme,
                      isBorder: widget.isBorderChildren,
                      isDark: isDark,
                      children: widget.children ?? [],
                      height: widget.heightChildren,
                    ),
                  ) ??
                  _buildColumnOrListView(
                    isColumnOrListView: widget.isChildrenColumnOrListView,
                    colorScheme: colorScheme,
                    isBorder: widget.isBorderChildren,
                    isDark: isDark,
                    children: widget.children ?? [],
                    height: widget.heightChildren,
                  ),
          ],
        ),
      );
    }

    final child = widget.getFatherWidget?.call(buildMainChild()) ?? buildMainChild();

    return 
      Container(
      height:widget.heightFather,
      child:_thisExpanded(isColumnOrListView: widget.isNotFatherListView, child: child)
      );
  }

  Widget _thisExpanded({required bool isColumnOrListView, required Widget child}) {
    if (isColumnOrListView) return Expanded(child: child);
    return child;
  }

  Widget _buildContainer({
    required ColorScheme colorScheme,
    required bool isDark,
    required Widget child,
    required bool isBorder,
    EdgeInsets? padding,
    double? height,
    EdgeInsetsGeometry margin = const EdgeInsets.only(left: 8, right: 8, top: 8, bottom: 8),
  }) {
    final background = widget.getBackground?.call(colorScheme) ?? colorScheme.surface;
    return Container(
      height: height,
      margin: margin,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: !isBorder
          ? null
          : BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: colorScheme.outline.withOpacity(0.2),
              ),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
      child: child,
    );
  }

  Widget _buildColumnOrListView({
    required bool isColumnOrListView,
    required ColorScheme colorScheme,
    required bool isDark,
    required bool isBorder,
    required List<Widget> children,
    bool isExpandedChildrenColumn = false,
    double? height,
  }) {
    if (isColumnOrListView) {
      return _buildContainer(
        colorScheme: colorScheme,
        isDark: isDark,
        isBorder: isBorder,
        height: height,
        margin: const EdgeInsets.only(bottom: 8, top: 5),
        padding: const EdgeInsets.only(right: 10, left: 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      );
    } else {
      // For a scrollable list inside a fixed-height container we allow internal scrolling.
      return _buildContainer(
        colorScheme: colorScheme,
        isDark: isDark,
        isBorder: isBorder,
        height: height ?? heightChildrenGet,
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(10),
        child: ListView(
          shrinkWrap: false,
          physics: const AlwaysScrollableScrollPhysics(),
          children: children,
        ),
      );
    }
  }
}
