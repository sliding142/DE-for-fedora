import QtQuick
import QtQuick.Layouts

Window {
    width: 1280
    height: 28
    visible: false
    color: "#CC1E1E22"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 16

        Text {
            text: "✦ Dhruva"
            color: "#FFFFFF"
            font.bold: true
            font.pixelSize: 13
        }

        Text { text: "File"; color: "#D0D0D5"; font.pixelSize: 13 }
        Text { text: "Edit"; color: "#D0D0D5"; font.pixelSize: 13 }
        Text { text: "View"; color: "#D0D0D5"; font.pixelSize: 13 }

        Item { Layout.fillWidth: true }

        Text {
            id: clockText
            color: "#FFFFFF"
            font.pixelSize: 13
            text: Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm AP")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clockText.text = Qt.formatDateTime(new Date(), "ddd MMM d  hh:mm AP")
            }
        }
    }
}
