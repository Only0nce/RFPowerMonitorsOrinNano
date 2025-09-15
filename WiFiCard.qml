import QtQuick 2.12
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.0
import QtGraphicalEffects 1.12
Page {
    id: item1
    width: 1024 //515
    height: 560 //432
    property string ssid: "SSID"
    property real signalLevel: 50
    property real encryptionkey: 1
    property int connectstatus: 0
    property bool txPTTStatusOn: false
    property bool rxSQLStatusOn: false
    property int trxModeSelect: 0
    property string selectedColor: "#2196F3"
    property string unSelectedColor: "#070725"
    property bool mainRxEnable: true
    property bool mainTxEnable: true
    property bool standbyRxEnable: true
    property bool standbyTxEnable: true
    property string password: ""
    property bool remember: password != ""
    property int channelId: 0


    Material.theme: Material.Dark
    Item {
        id: wifiinfo
        anchors.fill: parent
        ToolButton
        {
            font.family: uiFamily
            id: changeChannelButton1
            anchors.fill: parent
            z: 1
            contentItem: Rectangle {
                id: rectangle
                // color: "#99073642"
                // opacity: 0.5
                color: "#79262626"
                anchors.fill: parent
                MenuButtonItem {
                    name: signalLevel+"%"
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    imagePath: signalLevel >= 80 ? "png/signal-wifi-4-bar-256.png" : signalLevel >= 60 ? "png/signal-wifi-3-bar-256.png" : signalLevel >= 40 ? "png/signal-wifi-2-bar-256.png" : signalLevel >= 20 ? "png/signal-wifi-1-bar-256.png" : "png/signal-wifi-0-bar-256.png"
                    fontsize: 13
                    bgColor: "#00000000"
                    fillColor: connectstatus ? "white" : "#55ffffff"
                }

                Label {
                    id: labelSSID
                    font.family: uiFamily
                    text: ssid
                    anchors.verticalCenter: parent.verticalCenter
                    font.pointSize: 20
                    anchors.horizontalCenter: parent.horizontalCenter
                    color: connectstatus ? "white" : "#55ffffff"
                }

                Image {
                    id: lockImage
                    width: 24
                    height: 24
                    visible: encryptionkey == 1
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    source: "svgs/solid/lock.svg"
                    anchors.leftMargin: 8
                    fillMode: Image.PreserveAspectFit
                    ColorOverlay{
                        anchors.fill: lockImage
                        source:lockImage
                        anchors.bottomMargin: -2
                        color:"#55ffffff"
                        transform:rotation
                        antialiasing: true
                    }
                }
            }
            onClicked:
            {
                cur_ssid = ssid
                cur_Signallevel = signalLevel
                cur_Encryptionkey = encryptionkey
                cur_password = password
                cur_connected = connectstatus

                console.log("listView.currentIndex",listView.currentIndex)
                if (listView.currentIndex == 14)
                {
                    console.log("WifiCard currentIndex == 14")
                    listView.currentIndex = 15
                }
                // else {
                //     console.log("WifiCard currentIndex != 14")
                //     listView.currentIndex = 16
                // }
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;formeditorColor:"#000000";formeditorZoom:0.8999999761581421}
}
##^##*/
