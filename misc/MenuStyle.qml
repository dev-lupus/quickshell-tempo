import Quickshell
import QtQuick

import qs

// legit just a premade Rectangle with color border and rounding.
// I'll be making a LOT of popups
Rectangle {

	color: "#C0" + Theme.q.background.replace("#", "")
	border {
		color: Theme.q.lowclrAlt
		width: 7
	}
	radius: 22

}
