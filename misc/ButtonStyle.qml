import Quickshell
import QtQuick

import qs

Rectangle {
	required property bool highLight

	border {
		color: Theme.q.highclr
		width: parent.implicitWidth / parent.implicitHeight
	}

	color: highLight ? Theme.q.highclrAlt : Theme.q.highclrMute
}
