import Quickshell
import Quickshell.Hyprland
import QtQuick

import qs

Row {
	id: root
	required property var monitorData
	required property var barHeight

	spacing: 7.5

	leftPadding: 10

	Repeater {
		// turn the ObjectModel into a list, use JS filter function on it
		// p represents the filtered object inside the filter condition -- lambda / arrow function
		model: Hyprland.workspaces.values.filter( p => p.monitor.id == monitorData.id )

		Text { 
			text: "󰮯"

			anchors.verticalCenter: parent.verticalCenter

			color: 
				modelData.id == Hyprland.focusedWorkspace.id ?
				Theme.q.highclr : ( (modelData.toplevels.values.length > 0) ? Theme.q.lowclr : Theme.q.lowclrMute ) 
			font {
				pixelSize: root.barHeight * 0.75
				family: Theme.q.fFont
			}
		}
	}
	Hourglass{
		anchors.verticalCenter: parent.verticalCenter

		height: 20
		width: 20
	}
}
