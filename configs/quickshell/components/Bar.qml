import Quickshell
import QtQuick
import QtQuick.Layouts
import "../"

PanelWindow {
    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: Theme.barHeight
    color: "transparent"

    Item {
        anchors {
            fill: parent
            margins: 4
        }

        BarSection {
            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
            }

            Workspaces {}
        }

        BarSection {
            anchors.centerIn: parent

            Datetime {}
        }

        BarSection {
            anchors {
                right: parent.right
                verticalCenter: parent.verticalCenter
            }

            RowLayout {
                spacing: 8

                Bluetooth {}
                Network {}
                Battery {}
            }
        }
    }
}
