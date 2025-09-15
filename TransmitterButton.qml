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
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button
    property alias columnLayout: columnLayout



//    DropShadow {
//        id: dropShadow
//        anchors.fill: rectangle
//        horizontalOffset: 0//rectangle.height/100
//        verticalOffset: 0//rectangle.height/100
//        radius: rectangle.radius
//        samples: 9
//        color: "#060606"//rectangle.color
//        opacity: 1
//        source: rectangle
//    }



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
            anchors.bottomMargin: 27
            anchors.topMargin: 13
            anchors.fill: parent
            anchors.leftMargin: 0
            anchors.rightMargin: 0



            Image {
                id: backButtonImage
                Layout.preferredHeight: rectangle.height*0.5
                Layout.preferredWidth: rectangle.height*0.75
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                fillMode: Image.PreserveAspectFit
                horizontalAlignment: Image.AlignHCenter
                source: "images/newRoleIcon.png"
                verticalAlignment: Image.AlignVCenter
            }
            Label {
                id: label
                color: "#ccffffff"
                font.family: uiFamily
                text:  iconName
                font.bold: false
                font.italic: false
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                font.pointSize: 16
                Layout.fillWidth: true
                verticalAlignment: Text.AlignTop
                horizontalAlignment: Text.AlignHCenter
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
    D{i:0;autoSize:true;height:400;width:600}D{i:2}D{i:3}D{i:4}D{i:5}
}
##^##*/
