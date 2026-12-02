// this file will later read the theme.json file
// everything in q is placeholder and representative of what will be in theme.json

pragma Singleton

import Quickshell
import QtQuick

Singleton {

	readonly property var q: QtObject {
		property var highclr: "#" + "FF5722"
		property var lowclr: "#" + "76ABAE"

		property var highclrAlt: "#" + "FA3518"
		property var lowclrAlt: "#" + "CFEAE0"

		property var highclrMute: "#" + "E89B5B"
		property var lowclrMute: "#" + "2F4A63"

		property var good: "green"
		property var normal: "yellow"
		property var bad: "orange"
		property var critical: "red"

		property var background: "#" + "131B2B"
		property var txtclr: "#" + "EFE8DD"
		property string fFont: "JetBrainsMono Nerd Font Propo"

	}

}
