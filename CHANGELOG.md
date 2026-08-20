## 0.1.1 - 2026-08-20

### Fixed

- Pointed the README's complete-example link to the pub.dev Example tab instead
  of a dartdoc URL, because executable `example/lib/main.dart` files do not
  receive standalone dartdoc pages.

## 0.1.0 - 2026-08-20

Initial release.

### Added

- Generic `DropdownItem<T>` values and controlled selection.
- Local, case-insensitive label search.
- Custom local matching through `searchMatcher`.
- Debounced asynchronous item loading with loading, error, retry, empty-state,
  and stale-response handling.
- Material dialog and modal bottom-sheet popup modes.
- Standard `FormField<T>` validation, saving, and auto-validation.
- Custom value comparison for model objects through `valueEquals`.
- Optional clear button, clear callback, and selected-item checkmark.
- Independent `InputDecoration` support for the closed field and search input.
- Text, title, icon, padding, shape, color, cursor, and keyboard customization.
- Custom field, popup-item, dialog-title, and empty-result builders.
- Disabled state and barrier-dismissal control.
- Async selected-item caching so its label remains visible after selection.
- Runnable Android example for local and asynchronous search.
- Widget tests covering search, selection, validation, disabled state, custom
  matching, clearing, model equality, bottom sheets, and async loading.
