import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property real buttonID: 0
    property string iconName: "New Role"
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button
    property bool setfocus: false

    width: 300
    height: 100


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


        RowLayout {
            y: 79
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left

            Image {
                id: backButtonImage
                Layout.preferredWidth: 120
                Layout.preferredHeight: 60
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                fillMode: Image.PreserveAspectFit
                horizontalAlignment: Image.AlignHCenter
                source: "images/role.png"
                verticalAlignment: Image.AlignVCenter
            }

            Label {
                id: label
                color: "#ccffffff"
                text:  iconName
                font.family: uiFamily
                font.bold: setfocus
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


























































































