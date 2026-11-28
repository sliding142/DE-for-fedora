import QtQuick
import QtQuick.Layouts

Window {
    id: barWindow
    width: 1280
    height: 24
    visible: false
    color: "transparent"

    // Reactive theme state (driven by wallpaper audit later)
    property bool lightBackground: true
    property color fgColor: lightBackground ? "#141418" : "#FFFFFF"
    property color mutedFgColor: lightBackground ? "#2C2C34" : "#D8D8E0"
    property color shadowColor: lightBackground ? "#55FFFFFF" : "#88000000"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 6
        anchors.rightMargin: 10
        spacing: 14

        // Star Logo (far left, separated from global menu)
        Canvas {
            id: dhruvaLogo
            width: 16
            height: 16
            Layout.alignment: Qt.AlignVCenter
            Layout.rightMargin: 4
            antialiasing: true

            property color strokeColor: barWindow.fgColor
            onStrokeColorChanged: requestPaint()

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();

                var cx = width / 2;
                var cy = height / 2;
                var rCardinal = width * 0.44;
                var rDiagonal = width * 0.26;
                var rInner = width * 0.10;

                ctx.beginPath();
                for (var i = 0; i < 16; i++) {
                    var angle = (i * Math.PI / 8) - (Math.PI / 2);
                    var r = (i % 4 === 0) ? rCardinal : ((i % 4 === 2) ? rDiagonal : rInner);
                    var x = cx + Math.cos(angle) * r;
                    var y = cy + Math.sin(angle) * r;
                    if (i === 0) ctx.moveTo(x, y);
                    else ctx.lineTo(x, y);
                }
                ctx.closePath();

                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = 1.6;
                ctx.lineJoin = "round";
                ctx.stroke();
            }
        }

        // First global menu entry (active app / desktop name)
        Text {
            text: "Dhruva"
            color: barWindow.fgColor
            font.bold: true
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            Layout.alignment: Qt.AlignVCenter
            style: Text.Raised
            styleColor: barWindow.shadowColor
        }

        Text {
            text: "File"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            Layout.alignment: Qt.AlignVCenter
            style: Text.Raised
            styleColor: barWindow.shadowColor
        }

        Text {
            text: "Edit"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            Layout.alignment: Qt.AlignVCenter
            style: Text.Raised
            styleColor: barWindow.shadowColor
        }

        Text {
            text: "View"
            color: barWindow.mutedFgColor
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            Layout.alignment: Qt.AlignVCenter
            style: Text.Raised
            styleColor: barWindow.shadowColor
        }

        Item { Layout.fillWidth: true }

        Text {
            id: clockText
            color: barWindow.fgColor
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            Layout.alignment: Qt.AlignVCenter
            style: Text.Raised
            styleColor: barWindow.shadowColor
            text: Qt.formatDateTime(new Date(), "ddd, MMM d  hh:mm AP")

            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clockText.text = Qt.formatDateTime(new Date(), "ddd, MMM d  hh:mm AP")
            }
        }
    }
}
