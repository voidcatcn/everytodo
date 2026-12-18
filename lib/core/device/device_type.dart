enum DeviceType { watch, phone, tablet, desktop, web }

enum DeviceTarget {
  auto,
  phone,
  watch;

  static DeviceTarget get configured => parseDeviceTarget(
    const String.fromEnvironment(
      'EVERY_TODO_DEVICE_TARGET',
      defaultValue: 'auto',
    ),
  );

  bool matches(DeviceType device) {
    return switch (this) {
      DeviceTarget.auto => true,
      DeviceTarget.phone => device != DeviceType.watch,
      DeviceTarget.watch => device == DeviceType.watch,
    };
  }
}

DeviceTarget parseDeviceTarget(String? value) {
  return switch (value?.trim().toLowerCase()) {
    'phone' => DeviceTarget.phone,
    'watch' => DeviceTarget.watch,
    _ => DeviceTarget.auto,
  };
}
