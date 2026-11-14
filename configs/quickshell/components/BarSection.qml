import QtQuick
import "../"

Rectangle {
    id: section

    default property alias content: holder.data
    property real padding: 8

    implicitHeight: Theme.barItemHeight
    implicitWidth: holder.childrenRect.width + padding * 2
    color: Qt.alpha(Theme.bgColor, 0.8)
    radius: Theme.barRadius

    Item {
        id: holder
        anchors.centerIn: parent
        height: childrenRect.height
        width: childrenRect.width
    }
}
