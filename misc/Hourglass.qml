import Quickshell
import QtQuick

import qs

Rectangle {
	required property bool loading

	id: root

	property int ang: 0
	property int state: 1
	property var hourglass: ""
	property bool doRot: true
	
	color: "#00000000"


	Text {
		id: icon
		text: root.hourglass

		transform: Rotation { id:rot; origin.x: icon.width / 2; origin.y: icon.height / 2; angle: root.ang }

		color: root.loading ? Theme.q.txtclr : "#00000000"
		font {
			family: Theme.q.fFont
			pixelSize: parent.height
		}

		anchors.centerIn: parent
	}

	Behavior on ang {
		enabled: root.doRot
		NumberAnimation { duration: 600; easing.type: Easing.InOutQuad }
	}
	Timer {
		interval: 600
		repeat: true
		running: root.loading

		onTriggered: {
			switch(root.state){
				case(1): root.doRot = false; root.ang = 0; root.doRot = true; root.hourglass = ""; root.state = 2; break
				case(2): root.hourglass = ""; root.state = 3; break
				case(3): root.hourglass = ""; root.state = 4; break
				case(4): root.ang += 180; root.state = 1; break
			}
		}
	}
}
