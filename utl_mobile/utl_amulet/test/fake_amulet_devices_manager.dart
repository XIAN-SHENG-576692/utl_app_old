import 'dart:async';

import 'package:utl_amulet/adapter/amulet_device/dto/amulet_device_data_dto.dart';
import 'package:utl_amulet/domain/entity/amulet_entity.dart';
import 'package:utl_amulet/infrastructure/adapter/amulet_device/concrete_amulet_devices_manager.dart';

import 'dart:math';

class FakeAmuletDevicesManager extends ConcreteAmuletDevicesManager{
  FakeAmuletDevicesManager({required super.bluetoothDevicesHandler}) {
    _timer = Timer.periodic(const Duration(milliseconds: 3), (timer) {
      addBuffer(_generateRandomAmuletDeviceData("123"));
    });
  }
  late final Timer _timer;
  AmuletDeviceDataDto _generateRandomAmuletDeviceData(String deviceId) {
    final random = Random();
    return AmuletDeviceDataDto(
      deviceId: deviceId,
      time: DateTime.now(),
      accX: random.nextInt(65536) - 32768, // int16 範圍
      accY: random.nextInt(65536) - 32768,
      accZ: random.nextInt(65536) - 32768,
      accTotal: random.nextInt(65536), // uint16 範圍
      magX: random.nextInt(65536) - 32768,
      magY: random.nextInt(65536) - 32768,
      magZ: random.nextInt(65536) - 32768,
      magTotal: random.nextInt(65536),
      pitch: random.nextInt(65536) - 32768,
      roll: random.nextInt(65536) - 32768,
      yaw: random.nextInt(65536) - 32768,
      pressure: random.nextDouble() * 1000, // float32 模擬範圍
      temperature: random.nextInt(65536),
      posture: AmuletPostureType.values[random.nextInt(AmuletPostureType.values.length)],
      adc: random.nextInt(65536) - 32768,
      battery: random.nextInt(256), // uint8 範圍
      area: random.nextInt(256),
      step: random.nextInt(65536) - 32768,
      direction: random.nextInt(256),
    );
  }
}
