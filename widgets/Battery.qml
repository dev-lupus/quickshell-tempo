import Quickshell
import Quickshell.Services.UPower
import QtQuick

import qs
import qs.menus

Item {
	id: root
	required property var barHeight

	implicitWidth: icon.width
	implicitHeight: barHeight

	readonly property var battery: UPower.displayDevice

	readonly property bool pending: battery.state == UPowerDeviceState.PendingCharge || battery.state == UPowerDeviceState.PendingDischarge


	// the battery icon
	Text {
		id: icon

		anchors.centerIn: parent

		color: {switch(true){
			case ( battery.percentage <= 0.15 ): return Theme.q.critical
			case ( battery.percentage <= 0.3 ): return Theme.q.bad
			case ( battery.percentage <= 0.6 ): return Theme.q.normal
			case ( battery.percentage <= 1.0 ): return Theme.q.good
		}}
		font {
			pixelSize: mouse.containsMouse ? root.barHeight * 0.5 : root.barHeight * 0.75
			family: Theme.q.fFont
		}

		text: mouse.containsMouse ? percenText : iconText
		readonly property var iconText: {switch(true){
			case ( battery.percentage <= 0.15 ): return ""
			case ( battery.percentage <= 0.3 ): return ""
			case ( battery.percentage <= 0.6 ): return ""
			case ( battery.percentage <= 0.9 ): return ""
			case ( battery.percentage <= 1.0 ): return ""
		}}
		readonly property var percenText: Math.floor(battery.percentage * 100) + "%"

	}

	MouseArea {
		id: mouse
		anchors.fill: parent
		hoverEnabled: true

		onClicked: menu.iconClicked = !menu.iconClicked
	}
	// status icon -  overlapping battery icon
	Text{
		id: status

		text: {switch(battery.state){
			case(UPowerDeviceState.Charging): return "󱐋"
			case(UPowerDeviceState.FullyCharged): return ""
			case(UPowerDeviceState.Empty): return ""
			default: return " "
		}}


		anchors.centerIn: parent
		visible: !mouse.containsMouse

		font {
			pixelSize: icon.font.pixelSize * 0.8
			bold: true
			family: Theme.q.fFont
		}
		color: Theme.q.txtclr

	}

	BatteryMenu {
		id: menu

		barHeight: root.barHeight
		battery: root.battery

		anchor.item: parent
	}
}
