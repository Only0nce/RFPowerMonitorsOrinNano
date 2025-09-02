import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property string iconName: "Transmitter"
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias button: button
    property alias columnLayout: columnLayout



    DropShadow {
        id: dropShadow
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
        width: 600
        height: 400
        anchors.fill: parent
        color: "#6626282b"
        radius: parent.height/50
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 0

        ColumnLayout {
            id: columnLayout
            x: 0
            y: 0
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter



            Image {
                id: backButtonImage
                Layout.preferredHeight: rectangle.height/2
                Layout.preferredWidth: rectangle.height/2
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                fillMode: Image.PreserveAspectFit
                anchors.fill: parent
                horizontalAlignment: Image.AlignHCenter
                source: "images/radioIcon.png"
                verticalAlignment: Image.AlignVCenter
            }
            Label {
                id: label
                color: "#ccffffff"
                text: iconName
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                font.italic: true
                font.bold: true
                font.pointSize: 20
                Layout.fillWidth: true
                verticalAlignment: Text.AlignVCenter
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















































































/*##^## Designer {
    D{i:0;autoSize:true;autorectangle.height:true;height:400;width:600}D{i:4;anchors_height:200;anchors_width:200;anchors_x:0;anchors_y:96}
D{i:5;anchors_height:200;anchors_width:200;anchors_x:0;anchors_y:10}D{i:3;anchors_height:200;anchors_x:0;anchors_y:0}
D{i:2;anchors_height:200;anchors_width:200;anchors_x:56;anchors_y:41}D{i:6;anchors_height:100;anchors_width:100}
}
 ##^##*/
