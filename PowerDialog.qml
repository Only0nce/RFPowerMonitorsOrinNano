import QtQuick 2.10
import QtQuick.Controls 2.2
import QtQuick.Layouts 1.2

Item {

    Rectangle {
        id: rectangle
        color: "#9e9e9e"
        radius: 5
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0; color: "#999999" }
            GradientStop { position: 1; color: "#cccccc" }
        }
    }

    GridLayout {
        x: 78
        y: 165
        columnSpacing: 50
        rowSpacing: 5
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        rows: 2
        columns: 3

        ToolButton {
            id: shutdownButton
            opacity: 0.8
            Layout.preferredHeight: rectangle.width/5
            Layout.preferredWidth: rectangle.width/5
            contentItem: Image {
                width: 100
                source: "images/powerButton.png"
                horizontalAlignment: Image.AlignHCenter
                verticalAlignment: Image.AlignVCenter
            }
            onClicked: shutdown()
        }

        ToolButton {
            id: restartButton
            opacity: 0.8
            Layout.preferredHeight: rectangle.width/5
            Layout.preferredWidth: rectangle.width/5
            contentItem: Image {
                width: 100
                verticalAlignment: Image.AlignVCenter
                source: "images/restartButton.png"
                horizontalAlignment: Image.AlignHCenter
            }
            onClicked: restart()
        }

        ToolButton {
            id: cancelButton
            opacity: 0.8
            Layout.preferredHeight: rectangle.width/5
            Layout.preferredWidth: rectangle.width/5
            contentItem: Image {
                width: 100
                verticalAlignment: Image.AlignVCenter
                source: "images/cancelBbutton.png"
                horizontalAlignment: Image.AlignHCenter
            }
            onClicked: contentDialog.close()
        }


        Label {
            id: label
            text: qsTr("Shutdown")
            color: "#000000"
            font.family: uiFamily
            font.pointSize: 16
            opacity: 1
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignBottom

        }

        Label {
            id: label1
            text: qsTr("Restart")
            color: "#000000"
            font.family: uiFamily
            font.pointSize: 16
            opacity: 1
            Layout.fillWidth: true
            verticalAlignment: Text.AlignBottom
            horizontalAlignment: Text.AlignHCenter
        }

        Label {
            id: label2
            text: qsTr("Cancel")
            color: "#000000"
            font.family: uiFamily
            font.pointSize: 16
            opacity: 1
            Layout.fillWidth: true
            verticalAlignment: Text.AlignBottom
            horizontalAlignment: Text.AlignHCenter
        }


    }

}









/*##^## Designer {
    D{i:0;autoSize:true;height:480;width:640}D{i:1;anchors_x:189;anchors_y:205}
}
 ##^##*/
