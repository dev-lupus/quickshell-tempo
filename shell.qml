import Quickshell
import Quickshell.Hyprland
import QtQuick 

import qs.widgets

Scope {
	// an example to test different values without a test object
	Component.onCompleted: console.log("Quickshell")

	Variants {
		model: Hyprland.monitors.values

		PanelWindow {
			id: bar
			required property var modelData

	  		anchors {
    			top: true
				left: true
				right: true
			}
			color: "#00000000"


			// Source - https://stackoverflow.com/a/17445322
			// Posted by Yannis, modified by community. See post 'Timeline' for change history
			// Retrieved 2026-11-19, License - CC BY-SA 3.0
			function gcdCalc(a,b) { // altered function name from gcd to gcdCalc
			    a = Math.abs(a);
			    b = Math.abs(b);
			    if (b > a) {var temp = a; a = b; b = temp;}
			    while (true) {
			        if (b == 0) return a;
			        a %= b;
			        if (a == 0) return b;
			        b %= a;
			    }
			}

			// calculating the greatest common dividor of the screen resolution
			property var gcd: gcdCalc( modelData.width, modelData.height )
			// set the bar height to 2% of the screen's height as if it were a 16:9 display
			property var imgScreenHeight: ( modelData.height / gcd ) == 9 
				? modelData.height 
				: (modelData.height / (modelData.height / (gcd / 2))) * 9 // for 16:10 displays -- only got 16:9 and 16:10 displays atm
			implicitHeight: imgScreenHeight * 0.025



			// Actual Bar setup
			Rectangle {
				anchors.fill: parent
				color: Theme.q.background
			}
			Clock {
				barHeight: bar.height
				anchors.centerIn: parent
			}
			Workspaces {
				monitorData: modelData	
				barHeight: bar.height
				anchors {
					left: parent.left
					verticalCenter: parent.verticalCenter
				}
			}
			Row{
				anchors {
					right: parent.right
					verticalCenter: parent.verticalCenter
				}
				spacing: 10
				rightPadding: 10


				Wifi {
					barHeight: bar.height
					anchors.verticalCenter: parent.verticalCenter
				}
				Battery {
					barHeight: bar.height
					anchors.verticalCenter: parent.verticalCenter
				}
			}
		}
	}
}
