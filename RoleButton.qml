import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property real buttonID: 0
    property string iconName: "New Site"
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button
    property bool selected: currentRoleIDSelected == buttonID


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
        color: selected ? "#cc26282b" : "#6626282b"
        radius: height*0.05
        border.color: "#0cf3b5"
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: selected ? 2 : 0

        ColumnLayout {
            id: columnLayout
            anchors.fill: parent
            anchors.topMargin: 10
            anchors.bottomMargin: 15
            Image {
                id: backButtonImage
                horizontalAlignment: Image.AlignHCenter
                verticalAlignment: Image.AlignVCenter
                source: "images/newRoleIcon.png"
                Layout.fillHeight: true
                Layout.fillWidth: true
                fillMode: Image.PreserveAspectFit
                Layout.preferredWidth: rectangle.height*0.75
                Layout.preferredHeight: rectangle.height*0.5
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            }

            Label {
                id: label
                color: "#ccffffff"
                text: iconName
                font.family: uiFamily
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignTop
                Layout.fillHeight: true
                font.pointSize: 16
                font.italic: false
                font.bold: false
                Layout.preferredHeight: 24
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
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
    D{i:0;autoSize:true;height:400;width:600}D{i:5}
}
##^##*/
