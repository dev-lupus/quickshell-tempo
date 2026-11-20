import Quickshell
import QtQuick

import qs

Item{
	id: root
	required property var barHeight

	Text {
		id: mid

		text: Qt.formatDateTime( clock.date, "hh:mm ap")

		color: Theme.q.txtclr
		font {
			family: Theme.q.fFont
			pixelSize: barHeight / 2
			bold: true
		}

		leftPadding: rightPadding
		rightPadding: 7

		anchors.centerIn: parent
	}

	Text {
		text: Qt.formatDateTime( clock.date, "dddd" )

		color: Theme.q.txtclr
		font {
			family: Theme.q.fFont
			pixelSize: barHeight / 3
			bold: true		
		}

		anchors {
			right: mid.left
			verticalCenter: mid.top
		}
	}
		Text {
		text: Qt.formatDateTime( clock.date, "dd. MMM." )

		color: Theme.q.txtclr
		font {
			family: Theme.q.fFont
			pixelSize: barHeight / 3
			bold: true		
		}

		anchors {
			left: mid.right
			verticalCenter: mid.top
		}
	}
	


	SystemClock {
		id: clock
		precision: SystemClock.Seconds
	}
}
