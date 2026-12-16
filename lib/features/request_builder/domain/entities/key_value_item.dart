class KeyValueItem {
  const KeyValueItem({
    required this.id,
    this.key = '',
    this.value = '',
    this.enabled = true,
  });

  final String id;
  final String key;
  final String value;
  final bool enabled;

  bool get isEmpty => key.trim().isEmpty && value.trim().isEmpty;

  KeyValueItem copyWith({
    String? id,
    String? key,
    String? value,
    bool? enabled,
  }) {
    return KeyValueItem(
      id: id ?? this.id,
      key: key ?? this.key,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is KeyValueItem &&
        other.id == id &&
        other.key == key &&
        other.value == value &&
        other.enabled == enabled;
  }

  @override
  int get hashCode => Object.hash(id, key, value, enabled);
}
