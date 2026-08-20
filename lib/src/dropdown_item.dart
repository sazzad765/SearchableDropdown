import 'package:flutter/foundation.dart';

/// An item displayed by [CustomSearchableDropdown].
@immutable
class DropdownItem<T> {
  /// Creates an item with a visible [label] and an associated [value].
  const DropdownItem({required this.label, required this.value});

  /// The text shown in the dropdown.
  final String label;

  /// The value returned when this item is selected.
  final T value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DropdownItem<T> && other.label == label && other.value == value;

  @override
  int get hashCode => Object.hash(label, value);
}

/// Backwards-compatible spelling used by the original widget.
@Deprecated('Use DropdownItem instead.')
typedef DropDownItem<T> = DropdownItem<T>;
