import Quickshell
import Quickshell.Networking
import Quickshell.Io
import QtQuick

import qs
import qs.menus

Item {
	required property var barHeight

	id: root

	implicitWidth: icon.width
	implicitHeight: icon.height

	// find returns the first found object, filter returns a list of objects that match the filter
	property var primNetDevice: Networking.devices.values.find( p => p.name == primNetDeviceProc.netDeviceName )
	property var wifiSignalStrength: primNetDevice.networks.values.find( p => p.connected )?.signalStrength ?? null

	Text {
		id: icon
		anchors.centerIn: parent

		text: Networking.wifiEnabled ? netType : "󰤭"
		property var netType: {switch(primNetDevice.type){
			case(DeviceType.Wifi): return wifiStrength
			case(DeviceType.Wired): return "󰌗"
			default: return ""
		}}
		property var wifiStrength: {switch(true){
			case(wifiSignalStrength <= 0.2): return "󰤯"
			case(wifiSignalStrength <= 0.4): return "󰤟"
			case(wifiSignalStrength <= 0.6): return "󰤢"
			case(wifiSignalStrength <= 0.8): return "󰤥"
			case(wifiSignalStrength > 0.8): return "󰤨" 
		}}

		font {
			pixelSize: barHeight * 0.75
			family: Theme.q.fFont
		}
		color: Theme.q.txtclr
	}

	MouseArea {
		id: mouse
		anchors.fill: parent

		onClicked: menu.iconClicked = !menu.iconClicked
	}
	Process {
		id: primNetDeviceProc
		running: true
		onRunningChanged: if (!running) running = true
		command: [ "sh", "-c", "ip route | sed -nE '1s/^default .* dev ([^ ]+) .*/\\1/p'" ]
		property var netDeviceName: ""
		stdout: StdioCollector {
			onStreamFinished: primNetDeviceProc.netDeviceName = this.text.replace("\n", "") 
		}
	}
	WifiMenu {
		id: menu

		barHeight: root.barHeight

		anchor.item: parent

	}
}
