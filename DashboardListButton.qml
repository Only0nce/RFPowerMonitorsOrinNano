import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property real buttonID: 0
    property string iconName: "New Power Sensor"
    property real freq: 0
    property real maxWattPower: 50
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button
    property bool setfocus: false
    width: 300
    height: 100
    property alias label1: label1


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
        radius: height*0.05
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 0

        RowLayout {
            y: 79
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left

            Image {
                id: backButtonImage
                Layout.preferredWidth: 90
                Layout.preferredHeight: 40
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                fillMode: Image.PreserveAspectFit
                horizontalAlignment: Image.AlignHCenter
                source: "images/radioIcon.png"
                verticalAlignment: Image.AlignVCenter
            }

            ColumnLayout {
                width: 205
                spacing: 0
                Layout.bottomMargin: 8
                Layout.topMargin: 8
                Layout.fillWidth: true

                Label {
                    id: label
                    color: "#ccffffff"
                    text:  iconName
                    font.family: uiFamily
                    Layout.fillHeight: true
                    font.bold: setfocus
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    font.pointSize: 16
                    Layout.fillWidth: true
                    verticalAlignment: Text.AlignBottom
                    horizontalAlignment: Text.AlignHCenter
                }

                Label {
                    id: label1
                    color: "#ccffffff"
                    text:freq != 0 ? (freq/1e6).toFixed(4) + " MHz" : ""
                    font.family: uiFamily
                    font.pointSize: 14
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    font.bold: setfocus
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    verticalAlignment: Text.AlignTop
                    horizontalAlignment: Text.AlignHCenter
                }
            }

        }

    }
    ToolButton {
        id: button
        anchors.fill: parent

        z: 2
        onClicked: {

        }
    }

}































































































/*##^## Designer {
    D{i:0;autorectangle.height:true}D{i:4;anchors_height:200;anchors_width:200;anchors_x:0;anchors_y:96}
D{i:6;anchors_height:100;anchors_width:100;anchors_x:0;anchors_y:10}D{i:5;anchors_height:200;anchors_width:200;anchors_x:0;anchors_y:10}
D{i:3;anchors_height:200;anchors_x:0;anchors_y:0}D{i:2;anchors_height:200;anchors_width:200;anchors_x:56;anchors_y:41}
D{i:8;anchors_height:100;anchors_width:100}
}
 ##^##*/
