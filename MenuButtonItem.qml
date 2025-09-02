import QtQuick 2.12
import QtQuick.Layouts 1.0
import QtQuick.Controls 2.12
import QtGraphicalEffects 1.12
Item {
    id:mainItem
    width: 120
    height: width
    property string name: ""
    property string imagePath: "svgs/solid/th-large.svg"
    property string fillColor: "white"
    property real fontsize: 0
    property string bgColor: "#666666"
    property string textColor: fillColor
    Rectangle {
        color: bgColor
        radius: mainItem.width/12
        anchors.fill: parent

        ColumnLayout {
            anchors.fill: parent

            Image {
                id: menuImage
                fillMode: Image.PreserveAspectFit
                source: imagePath
                Layout.topMargin: mainItem.width/10
                Layout.fillHeight: true
                Layout.fillWidth: true
                ColorOverlay{
                    anchors.fill: menuImage
                    source:menuImage
                    color:fillColor
                    transform:rotation
                    antialiasing: true
                }
            }

            Label {
                visible: name != ""
                id: iConName
                text: name
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.pointSize: fontsize > 0 ? fontsize : (mainItem.width/9).toFixed(0) <= 0 ? 11 :(mainItem.width/9).toFixed(0)
                Layout.bottomMargin: 2
                Layout.fillWidth: true
                color: textColor
            }
        }
    }
}
