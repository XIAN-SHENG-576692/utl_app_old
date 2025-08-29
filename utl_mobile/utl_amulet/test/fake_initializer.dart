import 'package:utl_amulet/init/initializer.dart';
import 'package:utl_amulet/init/resources/infrastructure/bluetooth_resource.dart';

import 'fake_amulet_devices_manager.dart';

class FakeInitializer extends ConcreteInitializer {
  @override
  FakeAmuletDevicesManager createAmuletDevicesManager() {
    return FakeAmuletDevicesManager(
      bluetoothDevicesHandler: BluetoothResource.bluetoothDevicesHandler,
    );
  }
}
