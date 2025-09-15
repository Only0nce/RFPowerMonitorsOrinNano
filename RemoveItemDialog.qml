import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.0
Item {
    id: element
    property alias accepted: accepted
    property alias abort: abort
    property string title: "Remove"
    property alias rectangle: rectangle

    Rectangle {
        id: rectangle
        color: "#000000"
        radius: 8
        opacity: 0.9
        anchors.fill: parent
    }
//    SequentialAnimation {
//       id: playbanner
//       running: true
//       NumberAnimation { target: rectangle; property: "opacity"; to: 0.52; duration: 2000}
//   }

    ColumnLayout {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 8
        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.leftMargin: 8
        anchors.rightMargin: 8
        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 25

        Text {
            id: element1
            color: "#ccffffff"
            text: title
            font.family: uiFamily
            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            Layout.preferredWidth: 300
            Layout.fillHeight: true
            Layout.fillWidth: true
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            font.pixelSize: 24
        }

        RowLayout {
            Layout.preferredHeight: 65
            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            Layout.preferredWidth: 300

            Button{
                id: accepted
                text: "Ok"
                font.family: uiFamily
                opacity: 0.8
                Layout.preferredHeight: 65
                Layout.preferredWidth: 150
                Layout.fillWidth: true
                Layout.fillHeight: false
                font.pointSize: 16

            }

            Button {
                id: abort
                text: "CANCEL"
                font.family: uiFamily
                opacity: 0.8
                Layout.fillWidth: true
                Layout.fillHeight: false
                Layout.preferredHeight: 65
                Layout.preferredWidth: 150
                font.pointSize: 16
            }
        }
    }
}



























/*##^## Designer {
    D{i:0;autoSize:true;height:150;width:320}D{i:3;anchors_x:278;anchors_y:160}D{i:2;anchors_height:232;anchors_width:514;anchors_x:44;anchors_y:0}
}
 ##^##*/
