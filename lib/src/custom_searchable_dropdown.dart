import 'dart:async';

import 'package:flutter/material.dart';

import 'dropdown_item.dart';

/// Controls how the searchable list is presented.
enum DropdownPopupMode { dialog, bottomSheet }

/// Decides whether [item] matches a search [query].
typedef DropdownSearchMatcher<T> = bool Function(
  DropdownItem<T> item,
  String query,
);

/// Compares two dropdown values.
typedef DropdownValueEquals<T> = bool Function(T first, T second);

/// Loads dropdown items for a search query.
typedef DropdownAsyncItemsLoader<T> = Future<List<DropdownItem<T>>> Function(
  String query,
);

/// Builds the content displayed inside the closed dropdown field.
typedef DropdownFieldBuilder<T> = Widget Function(
  BuildContext context,
  DropdownItem<T>? selectedItem,
);

/// Builds an item displayed in the popup list.
typedef DropdownPopupItemBuilder<T> = Widget Function(
  BuildContext context,
  DropdownItem<T> item,
  bool isSelected,
);

/// A form field that opens a searchable list of generic values in a dialog.
class CustomSearchableDropdown<T> extends FormField<T> {
  /// Creates a searchable dropdown.
  CustomSearchableDropdown({
    super.key,
    T? value,
    required List<DropdownItem<T>> items,
    ValueChanged<T?>? onChanged,
    VoidCallback? onCleared,
    String? hintText,
    String? dialogTitle,
    String searchHintText = 'Search',
    String emptyResultText = 'No items found',
    super.enabled = true,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    int maxLines = 1,
    double dialogHeightFactor = 0.6,
    InputDecoration? decoration,
    InputDecoration? searchDecoration,
    TextStyle? textStyle,
    TextStyle? dialogTitleStyle,
    TextStyle? searchTextStyle,
    TextStyle? itemTextStyle,
    TextStyle? emptyResultTextStyle,
    DropdownFieldBuilder<T>? fieldBuilder,
    DropdownPopupItemBuilder<T>? popupItemBuilder,
    DropdownSearchMatcher<T>? searchMatcher,
    DropdownValueEquals<T>? valueEquals,
    DropdownAsyncItemsLoader<T>? asyncItemsLoader,
    Widget? dialogTitleWidget,
    Widget? emptyResultWidget,
    Widget? trailingIcon,
    Widget? clearIcon,
    Widget? selectedIcon,
    Color? dialogBackgroundColor,
    Color? searchCursorColor,
    ShapeBorder? dialogShape,
    EdgeInsets? dialogInsetPadding,
    EdgeInsetsGeometry? dialogContentPadding,
    EdgeInsetsGeometry? itemPadding,
    bool searchAutofocus = true,
    bool showClearButton = false,
    bool showSelectedCheckmark = true,
    TextInputType? searchKeyboardType,
    TextInputAction? searchInputAction,
    Duration searchDebounceDuration = const Duration(milliseconds: 300),
    DropdownPopupMode popupMode = DropdownPopupMode.dialog,
    bool barrierDismissible = true,
    super.validator,
    super.onSaved,
    super.autovalidateMode,
  })  : assert(maxLines > 0),
        assert(
          dialogHeightFactor > 0 && dialogHeightFactor <= 1,
          'dialogHeightFactor must be greater than 0 and at most 1.',
        ),
        super(
          initialValue: value,
          builder: (state) => _DropdownBody<T>(
            value: value,
            items: items,
            onChanged: onChanged,
            onCleared: onCleared,
            state: state,
            hintText: hintText,
            dialogTitle: dialogTitle,
            searchHintText: searchHintText,
            emptyResultText: emptyResultText,
            enabled: enabled,
            contentPadding: contentPadding,
            maxLines: maxLines,
            dialogHeightFactor: dialogHeightFactor,
            decoration: decoration,
            searchDecoration: searchDecoration,
            textStyle: textStyle,
            dialogTitleStyle: dialogTitleStyle,
            searchTextStyle: searchTextStyle,
            itemTextStyle: itemTextStyle,
            emptyResultTextStyle: emptyResultTextStyle,
            fieldBuilder: fieldBuilder,
            popupItemBuilder: popupItemBuilder,
            searchMatcher: searchMatcher,
            valueEquals: valueEquals,
            asyncItemsLoader: asyncItemsLoader,
            dialogTitleWidget: dialogTitleWidget,
            emptyResultWidget: emptyResultWidget,
            trailingIcon: trailingIcon,
            clearIcon: clearIcon,
            selectedIcon: selectedIcon,
            dialogBackgroundColor: dialogBackgroundColor,
            searchCursorColor: searchCursorColor,
            dialogShape: dialogShape,
            dialogInsetPadding: dialogInsetPadding,
            dialogContentPadding: dialogContentPadding,
            itemPadding: itemPadding,
            searchAutofocus: searchAutofocus,
            showClearButton: showClearButton,
            showSelectedCheckmark: showSelectedCheckmark,
            searchKeyboardType: searchKeyboardType,
            searchInputAction: searchInputAction,
            searchDebounceDuration: searchDebounceDuration,
            popupMode: popupMode,
            barrierDismissible: barrierDismissible,
          ),
        );
}

class _DropdownBody<T> extends StatefulWidget {
  const _DropdownBody({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.onCleared,
    required this.state,
    required this.hintText,
    required this.dialogTitle,
    required this.searchHintText,
    required this.emptyResultText,
    required this.enabled,
    required this.contentPadding,
    required this.maxLines,
    required this.dialogHeightFactor,
    required this.decoration,
    required this.searchDecoration,
    required this.textStyle,
    required this.dialogTitleStyle,
    required this.searchTextStyle,
    required this.itemTextStyle,
    required this.emptyResultTextStyle,
    required this.fieldBuilder,
    required this.popupItemBuilder,
    required this.searchMatcher,
    required this.valueEquals,
    required this.asyncItemsLoader,
    required this.dialogTitleWidget,
    required this.emptyResultWidget,
    required this.trailingIcon,
    required this.clearIcon,
    required this.selectedIcon,
    required this.dialogBackgroundColor,
    required this.searchCursorColor,
    required this.dialogShape,
    required this.dialogInsetPadding,
    required this.dialogContentPadding,
    required this.itemPadding,
    required this.searchAutofocus,
    required this.showClearButton,
    required this.showSelectedCheckmark,
    required this.searchKeyboardType,
    required this.searchInputAction,
    required this.searchDebounceDuration,
    required this.popupMode,
    required this.barrierDismissible,
  });

  final T? value;
  final List<DropdownItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final VoidCallback? onCleared;
  final FormFieldState<T> state;
  final String? hintText;
  final String? dialogTitle;
  final String searchHintText;
  final String emptyResultText;
  final bool enabled;
  final EdgeInsetsGeometry contentPadding;
  final int maxLines;
  final double dialogHeightFactor;
  final InputDecoration? decoration;
  final InputDecoration? searchDecoration;
  final TextStyle? textStyle;
  final TextStyle? dialogTitleStyle;
  final TextStyle? searchTextStyle;
  final TextStyle? itemTextStyle;
  final TextStyle? emptyResultTextStyle;
  final DropdownFieldBuilder<T>? fieldBuilder;
  final DropdownPopupItemBuilder<T>? popupItemBuilder;
  final DropdownSearchMatcher<T>? searchMatcher;
  final DropdownValueEquals<T>? valueEquals;
  final DropdownAsyncItemsLoader<T>? asyncItemsLoader;
  final Widget? dialogTitleWidget;
  final Widget? emptyResultWidget;
  final Widget? trailingIcon;
  final Widget? clearIcon;
  final Widget? selectedIcon;
  final Color? dialogBackgroundColor;
  final Color? searchCursorColor;
  final ShapeBorder? dialogShape;
  final EdgeInsets? dialogInsetPadding;
  final EdgeInsetsGeometry? dialogContentPadding;
  final EdgeInsetsGeometry? itemPadding;
  final bool searchAutofocus;
  final bool showClearButton;
  final bool showSelectedCheckmark;
  final TextInputType? searchKeyboardType;
  final TextInputAction? searchInputAction;
  final Duration searchDebounceDuration;
  final DropdownPopupMode popupMode;
  final bool barrierDismissible;

  @override
  State<_DropdownBody<T>> createState() => _DropdownBodyState<T>();
}

class _DropdownBodyState<T> extends State<_DropdownBody<T>> {
  DropdownItem<T>? _selectedItemCache;

  bool _valuesEqual(T first, T second) =>
      widget.valueEquals?.call(first, second) ?? first == second;

  @override
  void didUpdateWidget(covariant _DropdownBody<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && widget.state.value != widget.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.state.value != widget.value) {
          widget.state.didChange(widget.value);
        }
      });
    }
  }

  Future<void> _showItems() async {
    final popup = _SearchDialog<T>(
      items: widget.items,
      selectedValue: widget.state.value,
      valueEquals: widget.valueEquals,
      title: widget.dialogTitle,
      titleWidget: widget.dialogTitleWidget,
      titleStyle: widget.dialogTitleStyle,
      searchHintText: widget.searchHintText,
      searchDecoration: widget.searchDecoration,
      searchTextStyle: widget.searchTextStyle,
      searchCursorColor: widget.searchCursorColor,
      searchAutofocus: widget.searchAutofocus,
      searchKeyboardType: widget.searchKeyboardType,
      searchInputAction: widget.searchInputAction,
      searchMatcher: widget.searchMatcher,
      asyncItemsLoader: widget.asyncItemsLoader,
      searchDebounceDuration: widget.searchDebounceDuration,
      emptyResultText: widget.emptyResultText,
      emptyResultWidget: widget.emptyResultWidget,
      emptyResultTextStyle: widget.emptyResultTextStyle,
      itemTextStyle: widget.itemTextStyle,
      itemBuilder: widget.popupItemBuilder,
      itemPadding: widget.itemPadding,
      showSelectedCheckmark: widget.showSelectedCheckmark,
      selectedIcon: widget.selectedIcon,
      heightFactor: widget.dialogHeightFactor,
      backgroundColor: widget.dialogBackgroundColor,
      shape: widget.dialogShape,
      insetPadding: widget.dialogInsetPadding,
      contentPadding: widget.dialogContentPadding,
      popupMode: widget.popupMode,
    );
    final DropdownItem<T>? selection;
    if (widget.popupMode == DropdownPopupMode.bottomSheet) {
      selection = await showModalBottomSheet<DropdownItem<T>>(
        context: context,
        isScrollControlled: true,
        isDismissible: widget.barrierDismissible,
        enableDrag: widget.barrierDismissible,
        backgroundColor: Colors.transparent,
        builder: (_) => popup,
      );
    } else {
      selection = await showDialog<DropdownItem<T>>(
        context: context,
        barrierDismissible: widget.barrierDismissible,
        builder: (_) => popup,
      );
    }

    if (selection == null || !mounted) return;
    setState(() => _selectedItemCache = selection);
    widget.state.didChange(selection.value);
    widget.onChanged?.call(selection.value);
  }

  void _clear() {
    widget.state.didChange(null);
    widget.onChanged?.call(null);
    widget.onCleared?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    DropdownItem<T>? selected;
    for (final item in widget.items) {
      final currentValue = widget.state.value;
      if (currentValue != null && _valuesEqual(item.value, currentValue)) {
        selected = item;
        break;
      }
    }
    final cachedItem = _selectedItemCache;
    final currentValue = widget.state.value;
    if (selected == null && cachedItem != null && currentValue != null) {
      if (_valuesEqual(cachedItem.value, currentValue)) selected = cachedItem;
    }

    final defaultTrailing =
        widget.trailingIcon ?? const Icon(Icons.keyboard_arrow_down_outlined);
    final suffixIcon = selected != null && widget.showClearButton
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Clear selection',
                onPressed: widget.enabled ? _clear : null,
                icon: widget.clearIcon ?? const Icon(Icons.clear),
              ),
              defaultTrailing,
              const SizedBox(width: 12),
            ],
          )
        : defaultTrailing;
    final baseDecoration = widget.decoration ?? const InputDecoration();
    final decoration = baseDecoration.copyWith(
      hintText: widget.hintText ?? baseDecoration.hintText,
      errorText: widget.state.errorText,
      enabled: widget.enabled,
      contentPadding: widget.contentPadding,
      suffixIcon: suffixIcon,
    );

    return Semantics(
      button: true,
      enabled: widget.enabled,
      child: InkWell(
        onTap: widget.enabled ? _showItems : null,
        borderRadius: BorderRadius.circular(4),
        child: InputDecorator(
          decoration: decoration,
          isEmpty: selected == null,
          child: widget.fieldBuilder?.call(context, selected) ??
              Text(
                selected?.label ?? '',
                maxLines: widget.maxLines,
                overflow: TextOverflow.ellipsis,
                style: widget.textStyle ?? theme.textTheme.bodyLarge,
              ),
        ),
      ),
    );
  }
}

class _SearchDialog<T> extends StatefulWidget {
  const _SearchDialog({
    required this.items,
    required this.selectedValue,
    required this.valueEquals,
    required this.title,
    required this.titleWidget,
    required this.titleStyle,
    required this.searchHintText,
    required this.searchDecoration,
    required this.searchTextStyle,
    required this.searchCursorColor,
    required this.searchAutofocus,
    required this.searchKeyboardType,
    required this.searchInputAction,
    required this.searchMatcher,
    required this.asyncItemsLoader,
    required this.searchDebounceDuration,
    required this.emptyResultText,
    required this.emptyResultWidget,
    required this.emptyResultTextStyle,
    required this.itemTextStyle,
    required this.itemBuilder,
    required this.itemPadding,
    required this.showSelectedCheckmark,
    required this.selectedIcon,
    required this.heightFactor,
    required this.backgroundColor,
    required this.shape,
    required this.insetPadding,
    required this.contentPadding,
    required this.popupMode,
  });

  final List<DropdownItem<T>> items;
  final T? selectedValue;
  final DropdownValueEquals<T>? valueEquals;
  final String? title;
  final Widget? titleWidget;
  final TextStyle? titleStyle;
  final String searchHintText;
  final InputDecoration? searchDecoration;
  final TextStyle? searchTextStyle;
  final Color? searchCursorColor;
  final bool searchAutofocus;
  final TextInputType? searchKeyboardType;
  final TextInputAction? searchInputAction;
  final DropdownSearchMatcher<T>? searchMatcher;
  final DropdownAsyncItemsLoader<T>? asyncItemsLoader;
  final Duration searchDebounceDuration;
  final String emptyResultText;
  final Widget? emptyResultWidget;
  final TextStyle? emptyResultTextStyle;
  final TextStyle? itemTextStyle;
  final DropdownPopupItemBuilder<T>? itemBuilder;
  final EdgeInsetsGeometry? itemPadding;
  final bool showSelectedCheckmark;
  final Widget? selectedIcon;
  final double heightFactor;
  final Color? backgroundColor;
  final ShapeBorder? shape;
  final EdgeInsets? insetPadding;
  final EdgeInsetsGeometry? contentPadding;
  final DropdownPopupMode popupMode;

  @override
  State<_SearchDialog<T>> createState() => _SearchDialogState<T>();
}

class _SearchDialogState<T> extends State<_SearchDialog<T>> {
  late final TextEditingController _controller;
  late List<DropdownItem<T>> _filteredItems;
  Timer? _debounce;
  Object? _loadError;
  bool _isLoading = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _filteredItems = widget.items;
    if (widget.asyncItemsLoader != null) unawaited(_loadItems(''));
  }

  @override
  void didUpdateWidget(covariant _SearchDialog<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items && widget.asyncItemsLoader == null) {
      _filter(_controller.text);
    }
  }

  void _filter(String query) {
    final normalizedQuery = query.trim();
    setState(() {
      _filteredItems = normalizedQuery.isEmpty
          ? widget.items
          : widget.items
              .where(
                (item) =>
                    widget.searchMatcher?.call(item, normalizedQuery) ??
                    item.label.toLowerCase().contains(
                          normalizedQuery.toLowerCase(),
                        ),
              )
              .toList(growable: false);
    });
  }

  void _onSearchChanged(String query) {
    if (widget.asyncItemsLoader == null) {
      _filter(query);
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(
      widget.searchDebounceDuration,
      () => _loadItems(query.trim()),
    );
  }

  Future<void> _loadItems(String query) async {
    final loader = widget.asyncItemsLoader;
    if (loader == null) return;
    final requestId = ++_requestId;
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final items = await loader(query);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _filteredItems = items;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  bool _isSelected(DropdownItem<T> item) {
    final selectedValue = widget.selectedValue;
    if (selectedValue == null) return false;
    return widget.valueEquals?.call(item.value, selectedValue) ??
        item.value == selectedValue;
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    final error = _loadError;
    if (error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Unable to load items: $error'),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => _loadItems(_controller.text.trim()),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (_filteredItems.isEmpty) {
      return Center(
        child: widget.emptyResultWidget ??
            Text(
              widget.emptyResultText,
              style: widget.emptyResultTextStyle,
            ),
      );
    }
    return ListView.builder(
      itemCount: _filteredItems.length,
      itemBuilder: (context, index) {
        final item = _filteredItems[index];
        final isSelected = _isSelected(item);
        return ListTile(
          contentPadding: widget.itemPadding,
          selected: isSelected,
          title: widget.itemBuilder?.call(context, item, isSelected) ??
              Text(item.label, style: widget.itemTextStyle),
          trailing: isSelected && widget.showSelectedCheckmark
              ? widget.selectedIcon ?? const Icon(Icons.check)
              : null,
          onTap: () => Navigator.pop(context, item),
        );
      },
    );
  }

  Widget _buildContent() {
    final baseSearchDecoration =
        widget.searchDecoration ?? const InputDecoration();
    final searchDecoration = baseSearchDecoration.copyWith(
      hintText: baseSearchDecoration.hintText ?? widget.searchHintText,
      prefixIcon: baseSearchDecoration.prefixIcon ?? const Icon(Icons.search),
    );
    return SizedBox(
      width: double.maxFinite,
      height: MediaQuery.sizeOf(context).height * widget.heightFactor,
      child: Column(
        children: [
          TextField(
            controller: _controller,
            autofocus: widget.searchAutofocus,
            decoration: searchDecoration,
            style: widget.searchTextStyle,
            cursorColor: widget.searchCursorColor,
            keyboardType: widget.searchKeyboardType,
            textInputAction: widget.searchInputAction,
            onChanged: _onSearchChanged,
          ),
          const SizedBox(height: 8),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget? _buildTitle() {
    if (widget.titleWidget != null) return widget.titleWidget;
    final title = widget.title;
    return title == null || title.isEmpty
        ? null
        : Text(title, style: widget.titleStyle);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.popupMode == DropdownPopupMode.bottomSheet) {
      final title = _buildTitle();
      return Material(
        color: widget.backgroundColor,
        shape: widget.shape ??
            const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
        clipBehavior: Clip.antiAlias,
        child: SafeArea(
          child: Padding(
            padding: widget.contentPadding ?? const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  title,
                  const SizedBox(height: 16),
                ],
                _buildContent(),
              ],
            ),
          ),
        ),
      );
    }
    return AlertDialog(
      title: _buildTitle(),
      backgroundColor: widget.backgroundColor,
      shape: widget.shape,
      insetPadding: widget.insetPadding,
      contentPadding: widget.contentPadding,
      content: _buildContent(),
    );
  }
}
