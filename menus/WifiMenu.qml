import Quickshell
import Quickshell.Hyprland
import QtQuick

import qs
import qs.misc

PopupWindow {
	required property var barHeight
	id: root

	//=//PopUp setup\\==\\
	property bool iconClicked: false
	function dismissPopup() { root.iconClicked = false; }

	anchor.edges: Edges.Top
	anchor.margins.top: barHeight

	implicitWidth: 100 //infoColumn.width * 1.25
	implicitHeight: 200 //infoColumn.height * 1.25

	color: "#00000000"

	visible: iconClicked

	Shortcut {
		sequence: "Esc"
		onActivated: dismissPopup()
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
	}

}
