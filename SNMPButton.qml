import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property real buttonID: 0
    property string iconName: "New Receiver"
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button

    Rectangle {
        id: rectangle
        width: 600
        height: 400
        anchors.fill: parent
        color: "#a626282b"
        radius: height*0.05
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 0

        ColumnLayout {
            id: columnLayout
            anchors.fill: parent
            Image {
                id: backButtonImage
                source: "images/Terminal.png"
                fillMode: Image.PreserveAspectFit
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            }

            Label {
                id: label
                color: "#ccffffff"
                text: iconName
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pointSize: 16
                font.italic: false
                font.family: uiFamily
                font.bold: false
                Layout.preferredWidth: 640
                Layout.preferredHeight: 41
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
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
/*##^##
Designer {
    D{i:0;autoSize:true;height:400;width:600}D{i:2}D{i:3}D{i:4}
}
##^##*/
