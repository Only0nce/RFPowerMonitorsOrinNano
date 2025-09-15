import QtQuick 2.12
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.0
import QtGraphicalEffects 1.12
Page {
    id: page
    visible: true
    width: 1024 //515
    height: 560 //432
    Material.theme: Material.Dark
    Material.accent: colorPink

    Rectangle {
        id: rectangle
        // color: "#99073642"
        color: "#79262626"
        anchors.fill: parent
        WiFiCard {
            font.family: uiFamily
            id: wifiInfo
            width: (page.width)
            height: (page.height/4)
            ssid: cur_ssid
            signalLevel: cur_Signallevel
            encryptionkey: cur_Encryptionkey
            connectstatus: cur_connected
            password: cur_password
        }

        TextField {
            font.family: uiFamily
            id: textPassword
            x: 198
            y: 195
            width: 300
            font.pointSize: 16
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
            horizontalAlignment: Text.AlignHCenter
            anchors.verticalCenterOffset: -10
            placeholderText: qsTr("password")
            text: wifiInfo.encryptionkey ? wifiInfo.password : ""
            enabled: wifiInfo.encryptionkey
            echoMode: TextInput.PasswordEchoOnEdit
        }

        RowLayout {
            y: 344
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 8
            anchors.leftMargin: 8
            anchors.rightMargin: 8

            ToolButton {
                id: toolButton
                text: qsTr("BACK")
                font.family: uiFamily
                font.pointSize: 14
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.preferredWidth: 150
                onClicked:
                {
                    cur_ssid = ""
                    cur_Signallevel = 0
                    cur_Encryptionkey = false
                    cur_password = ""
                    cur_connected = false
                    console.log("Wifi Connect ToolButton Back:")
                    listView.currentIndex = 14
                }
            }

            ToolButton {
                id: toolButton2
                text: qsTr("FORGET")
                font.family: uiFamily
                font.pointSize: 14
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.preferredWidth: 150
                enabled: wifiInfo.remember
                onClicked:
                {
                    listView.currentIndex = 14
                    qmlCommand('{\"menuID\":\"forgotwifi\",\"ESSID\":\"'+ wifiInfo.ssid +'\"}')
                }
            }

            ToolButton {
                id: toolButton1
                text: wifiInfo.connectstatus ? qsTr("DISCONNECT") : qsTr("CONNECT")
                font.family: uiFamily
                font.pointSize: 14
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                Layout.preferredHeight: 80
                Layout.preferredWidth: 150
                enabled: ((wifiInfo.encryptionkey & textPassword.text.length >= 8) || ((wifiInfo.encryptionkey == false) & textPassword.text.length == ""))
                onClicked:
                {
                    listView.currentIndex = 14
                    if (wifiInfo.connectstatus)
                        qmlCommand('{\"menuID\":\"disconnectwifi\",\"ESSID\":\"'+ wifiInfo.ssid +'\"}')
                    else
                        qmlCommand('{\"menuID\":\"selectNetwork\",\"ESSID\":\"'+ wifiInfo.ssid +'\","password":\"'+textPassword.text+'\"}')
                }
            }
        }
    }

}
