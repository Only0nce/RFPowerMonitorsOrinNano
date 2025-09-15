import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    width: 300
    height: 100
    property alias vswrPeakLabel: vswrPeakLabel
    property alias rwdPeakLabel: rwdPeakLabel
    property alias fwdPeakLabel: fwdPeakLabel
    property alias durationLabel: durationLabel
    property alias timeLabel: timeLabel
    property alias dateLabel: dateLabel
    property string date: "01/01/2022"
    property string time: "00:00:00"
    property string duration: "00:00"
    property real fwdAvValue: 0
    property real rwdPeakValue: 0
    property real vswrPeakValue: 1.0
    property bool setfocus: false


    DropShadow {
        id: dropShadow
        visible: setfocus
        anchors.fill: rectangle
        horizontalOffset: 0//rectangle.height/100
        verticalOffset: 0//rectangle.height/100
        radius: rectangle.radius
        samples: 9
        color: "#060606"//rectangle.color
        opacity: 1
        source: rectangle
    }



    Rectangle {
        id: rectangle
        anchors.fill: parent
        color: "#6626282b"
        radius: 3
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 0

        GridLayout {
            anchors.fill: parent
            rowSpacing: 0
            rows: 2
            columns: 3

            Label {
                id: dateLabel
                color: "#ccffffff"
                text:date
                font.family: uiFamily
                Layout.preferredWidth: (parent.width-10)/3
                font.pointSize: 14
                Layout.fillHeight: true
                font.bold: setfocus
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                id: timeLabel
                color: "#ccffffff"
                text: time
                font.family: uiFamily
                Layout.preferredWidth: (parent.width-10)/3
                Layout.fillHeight: true
                font.pointSize: 14
                font.bold: setfocus
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                id: durationLabel
                color: "#ccffffff"
                text: duration
                font.family: uiFamily
                Layout.preferredWidth: (parent.width-10)/3
                Layout.fillHeight: true
                font.pointSize: 14
                font.bold: setfocus
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Label {
                id: fwdPeakLabel
                color: "#00ff00"
                text: fwdAvValue.toFixed(2)
                font.family: uiFamily
                font.bold: true
                Layout.preferredWidth: (parent.width-10)/3
                Layout.fillHeight: true
                font.pointSize: 14
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }

            Label {
                id: rwdPeakLabel
                color: "#ffff00"
                text: rwdPeakValue.toFixed(2)
                font.family: uiFamily
                font.bold: true
                Layout.preferredWidth: (parent.width-10)/3
                Layout.fillHeight: true
                font.pointSize: 14
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }

            Label {
                id: vswrPeakLabel
                color: "#00ffff"
                text: vswrPeakValue.toFixed(3)
                font.family: uiFamily
                font.bold: true
                Layout.preferredWidth: (parent.width-10)/3
                Layout.fillHeight: true
                font.pointSize: 14
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }

    }

}





































































































/*##^##
Designer {
    D{i:0;height:60}D{i:2}D{i:3}D{i:4}D{i:5}D{i:6}D{i:8}
}
##^##*/
