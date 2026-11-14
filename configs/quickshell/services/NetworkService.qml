pragma Singleton
import Quickshell.Networking
import QtQuick

QtObject {
    readonly property bool connected: Networking.connectivity !== NetworkConnectivity.None
    readonly property var networkStates: Networking.devices.values.map(d => d.state)

    readonly property NetworkDevice networkDevice: Networking.devices.values.find(d => d.connected) ?? null

    readonly property bool hasDevice: networkDevice !== null
    readonly property bool isWifi: networkDevice?.type === DeviceType.Wifi
    readonly property bool isWired: networkDevice?.type === DeviceType.Wired

    readonly property WifiNetwork wifiNetwork: {
        if (!isWifi)
            return null;
        return networkDevice.networks.values.find(d => d instanceof WifiNetwork && d.connected) ?? null;
    }

    readonly property int strength: wifiNetwork ? Math.round(wifiNetwork.signalStrength * 100) : 0

    readonly property list<string> icons: ["󰤯", "󰤟", "󰤢", "󰤥", "󰤨"]
    readonly property string wifiIcon: icons[Math.min(icons.length - 1, Math.floor(strength / 20))]

    readonly property string icon: {
        if (!connected || !hasDevice)
            return "󰤭";
        if (isWired)
            return "󰈀";

        return wifiIcon;
    }

    readonly property string label: wifiNetwork ? `${icon}  ${strength}%` : icon
}
