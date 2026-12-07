import UIKit
import Capacitor

class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(WatchPlugin())
        bridge?.registerPluginInstance(HealthWritePlugin())
        bridge?.registerPluginInstance(WearableDetectPlugin())
        bridge?.registerPluginInstance(AppSettingsPlugin())
    }
}
