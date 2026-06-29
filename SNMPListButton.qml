import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property real buttonID: 0
    property string iconName: "New SNMP"
    property string freqVal: ""
    property string rssiVal: ""
    property string radioStatus: ""
    property string sqlLevel: ""
    property string community: ""
    property string port: ""
    property int interval: 0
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
        border.width: 0


        ColumnLayout {
            id: columnLayout
            anchors.fill: parent

            RowLayout {
                id: rowLayout
                // anchors.fill: parent
                Image {
                    id: backButtonImage
                    source: "images/Terminal.png"
                    fillMode: Image.PreserveAspectFit

                    Layout.fillHeight: true
                    Layout.fillWidth: false
                    Layout.preferredWidth: 90
                    Layout.preferredHeight: 40
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                }


                Label {
                    id: label
                    color: "#ccffffff"
                    font.family: uiFamily
                    text: iconName
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignTop
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    font.pointSize: 16
                    font.bold: setfocus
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
























































































