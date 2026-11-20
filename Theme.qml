// this file will later read the theme.json file
// everything in q is placeholder and representative of what will be in theme.json

pragma Singleton

import Quickshell
import QtQuick

Singleton {

	property var q: QtObject {


		readonly property var background: "#" + "131B2B"
		readonly property var txtclr: "#" + "EFE8DD"
		readonly property string fFont: "JetBrains Mono NL"

	}

}
