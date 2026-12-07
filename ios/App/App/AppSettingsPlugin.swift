import Capacitor
import UIKit

// Opens this app's page in the iOS Settings app. @capacitor/app has no openUrl
// (it moved to @capacitor/app-launcher in Capacitor 3), so the old
// CapApp.openUrl('app-settings:') calls were rejected as unimplemented.
@objc(AppSettingsPlugin)
public class AppSettingsPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "AppSettingsPlugin"
    public let jsName = "AppSettings"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "open", returnType: CAPPluginReturnPromise),
    ]

    @objc func open(_ call: CAPPluginCall) {
        var urlString = UIApplication.openSettingsURLString
        if call.getString("target") == "notifications", #available(iOS 16.0, *) {
            urlString = UIApplication.openNotificationSettingsURLString
        }
        guard let url = URL(string: urlString) else {
            call.reject("Settings URL unavailable")
            return
        }
        DispatchQueue.main.async {
            UIApplication.shared.open(url, options: [:]) { opened in
                if opened {
                    call.resolve()
                } else {
                    call.reject("Could not open Settings")
                }
            }
        }
    }
}
