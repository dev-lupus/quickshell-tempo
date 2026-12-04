import Quickshell
import Quickshell.Networking
import QtQuick

import qs

Item {
	required property var barHeight

	id: root

	implicitWidth: icon.width
	implicitHeight: icon.height

	property var lanDevices: Networking.devices.values.filter( p => p.type == DeviceType.Wired )

	function checkForLan() {
	
	}

	Text {
		id: icon
		anchors.centerIn: parent

		text: Networking.wifiEnabled ? wifiStatus : "󰤯"
		property var wifiStatus: {switch(true){
			case(true): return "󰌗"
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

		// temporary
		onClicked: { Networking.wifiEnabled = !Networking.wifiEnabled }
	}
}
