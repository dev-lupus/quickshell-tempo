import Quickshell
import Quickshell.Services.UPower
import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls

import qs
import qs.misc

PopupWindow {
	required property var battery
	required property var barHeight
	id: root
	
	//=//PopUp setup\\==\\
	property bool iconClicked: false
	function dismissPopup() { root.iconClicked = false; }

	anchor.edges: Edges.Top
	anchor.margins.top: barHeight

	implicitWidth: infoColumn.width * 1.25
	implicitHeight: infoColumn.height * 1.25

	color: "#00000000"

	visible: iconClicked

	Item{
		focus: true
		Keys.onPressed: (event)=> { if (event.key == Qt.Key_Escape) dismissPopup(); }
	}
	HyprlandFocusGrab{
		id: grab
		windows: [ root ]
		active: root.iconClicked


		Component.onCompleted: grab.cleared.connect( dismissPopup )
	}

	//==//Menu style and option\\==\\
	MenuStyle {
		anchors{
			bottom: parent.bottom
		}

		implicitWidth: parent.width
		implicitHeight: parent.height  - root.barHeight * 0.25


		visible: root.visible

		Column{
			id: infoColumn
			anchors{
				horizontalCenter: parent.horizontalCenter
				top: parent.top
			}
			topPadding: parent.border.width + 10
			spacing: 5

			Text {
				id: title

				text: "Battery"

				color: Theme.q.txtclr
				font{
					pixelSize: 20
					family: Theme.q.fFont
					bold: true
				}
				topPadding: 10

				anchors {
					horizontalCenter: parent.horizontalCenter
				}
			}
			Text {
				text: "Percentage: " + Math.floor(battery.percentage * 100) + "%"

				color: Theme.q.txtclr
				font{
					pixelSize: 16
					family: Theme.q.fFont
				}

				anchors {
					horizontalCenter: parent.horizontalCenter
				}
			}
			Text {
				text: label + labelValue
				property string label: {switch(true){
					case(battery.state == UPowerDeviceState.FullyCharged): return "Fully Charged 󰄬"
					case(battery.state == UPowerDeviceState.Charging): return "Time to full: "
					case(battery.state == UPowerDeviceState.Discharging): return "Time to empty: "
				}}
				property string labelValue: {switch(true){
					case(battery.state == UPowerDeviceState.FullyCharged): return ""
					case(battery.state == UPowerDeviceState.Charging): return new Date(battery.timeToFull * 1000).toISOString().slice(11, 16);
					case(battery.state == UPowerDeviceState.Discharging): return new Date(battery.timeToEmpty * 1000).toISOString().slice(11, 16);
				}}
				
				color: Theme.q.txtclr
				font{
					pixelSize: 16
					family: Theme.q.fFont
				}

				anchors {
					horizontalCenter: parent.horizontalCenter
				}
			}
			Text {
				id: titleProfiles

				text: "Power Profiles"

				color: Theme.q.txtclr
				font{
					pixelSize: 20
					family: Theme.q.fFont
					bold: true
				}

				topPadding: 20

				anchors {
					horizontalCenter: parent.horizontalCenter
				}
			}
			Row{

				spacing: 0

				anchors.horizontalCenter: parent.horizontalCenter

				Repeater{
					model: 3

					Button {
						id: button

						implicitHeight: 25
						implicitWidth: 50

						flat: false
						highlighted: PowerProfiles.profile == pProfile

						text: {switch(pProfile){
							case(PowerProfile.PowerSaver): return "󰌪"
							case(PowerProfile.Balanced): return "󰗑"
							case(PowerProfile.Performance): return "󱓞"
						}}

						onClicked: PowerProfiles.profile = pProfile

						readonly property var pProfile: {switch(index){
							case(0): return PowerProfile.PowerSaver
							case(1): return PowerProfile.Balanced
							case(2): return PowerProfile.Performance
						}}

						background: ButtonStyle{
							highLight: PowerProfiles.profile == pProfile
						}
					}
				}
			}
		}
	}
}
