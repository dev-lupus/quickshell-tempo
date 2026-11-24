import Quickshell
import Quickshell.Hyprland
import QtQuick

import qs

Row {
	id: root
	required property var monitorData

	Repeater {
		// turn the ObjectModel into a list, use JS filter function on it
		// p represents the filtered object inside the filter condition -- lambda / arrow function
		model: Hyprland.workspaces.values.filter( p => p.monitor.id == monitorData.id )

		Text { text: " " + modelData.id ; color: Theme.q.txtclr }
	}
}
