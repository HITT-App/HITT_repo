import { Capacitor, registerPlugin } from "@capacitor/core"

interface AppSettingsPluginType {
  open(opts?: { target?: "app" | "notifications" }): Promise<void>
}

const AppSettings = registerPlugin<AppSettingsPluginType>("AppSettings")

export async function openAppSettings(target: "app" | "notifications" = "app"): Promise<boolean> {
  if (!Capacitor.isNativePlatform()) return false
  try {
    await AppSettings.open({ target })
    return true
  } catch {
    return false
  }
}
