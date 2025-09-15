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
    property real inputx: inputPanel.x
    property real inputy: inputPanel.y
    property bool wifiDHCPOn : curWifiDHCPOn

    property string strIpAddress: ""
    property string strSubnet: ""
    property string strGateway: ""
    property string strPriDNS: ""
    property string strSecDNS: ""
    property string setLocalAddress: ""

    onInputxChanged: {
        console.log("inputx",inputx)
        if (inputx == 70){
            gridView.height = 175
        }
        else {
            gridView.height = 275
        }
    }
    onInputyChanged: {
        console.log("inputy",inputy)
    }

    Rectangle {
        id: rectangle
        // color: "#79000000"
        color: "#79262626"
        border.color: "#00000000"
        anchors.fill: parent
        WiFiCard {
            font.family: uiFamily
            id: wifiInfo
            width: (page.width)
            height: 75
            ssid: cur_ssid
            signalLevel: cur_Signallevel
            encryptionkey: cur_Encryptionkey
            connectstatus: cur_connected
            password: cur_password
        }

        RowLayout {
            y: 354
            height: 70
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 8
            anchors.leftMargin: 8
            anchors.rightMargin: 8


            ToolButton {
                id: toolButtonBack
                text: qsTr("BACK")
                font.family: uiFamily
                font.pointSize: 14
                Layout.fillHeight: true
                Layout.preferredHeight: 50
                Layout.preferredWidth: 150
                onClicked:
                {
                    console.log("toolButtonBack")
                    listView.currentIndex = 15
                }
            }

            Rectangle {
                id: rectangle1
                width: 200
                height: 200
                color: "#00ffffff"
                Layout.fillHeight: true
                Layout.fillWidth: true


                Label {
                    id: label
                    y: 88
                    text: qsTr("DHCP")
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    horizontalAlignment: Text.AlignHCenter
                    font.family: uiFamily
                    font.pointSize: 12
                    Layout.fillWidth: true
                }
                Switch {
                    id: switchDhcp
                    y: 98
                    anchors.fill: parent
                    anchors.bottomMargin: 20
                    Layout.topMargin: 15
                    Layout.preferredHeight: 20
                    Layout.fillHeight: false
                    Layout.fillWidth: true
                    checked: wifiDHCPOn
                }
            }

            ToolButton {
                id: toolButtonApply
                text: "APPLY"
                Layout.fillHeight: true
                font.family: uiFamily
                font.pointSize: 14
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                Layout.preferredHeight: 80
                Layout.preferredWidth: 150
                onClicked:
                {
                    setLocalAddress = '{"menuID":"updateLocalNetwork","dhcpmethod":"'+ switchDhcp.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "phyNetworkName":"'+ 'wlan0' +'"}'
                    qmlCommand(setLocalAddress)
                    listView.currentIndex = 14
                }
            }



        }

        //        ListView {
        //            id: gridView
        //            contentHeight: (gridView.height/4)
        //            contentWidth: (gridView.width)
        //            anchors.fill: parent
        //            anchors.bottomMargin: 76
        //            anchors.topMargin: 81
        //            snapMode: GridView.NoSnap
        //            clip: true
        //            flickableDirection: Flickable.VerticalFlick
        //            delegate: Item {
        //                IPAddressBox {
        //                    width: (gridView.width)
        //                    height: (gridView.height/4)
        //                    name: titleName
        //                    addressValue: value
        //                }
        //            }
        //            model: wlan0Address
        //        }

        ListView
        {
            id: gridView
            height: 275
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            contentHeight: 275/4
            contentWidth: (gridView.width)
            anchors.topMargin: 81
            snapMode: GridView.NoSnap
            clip: true
            model: wlan0Address
            delegate: Item {
                width: (gridView.width)
                height: 275/4
                IPAddressBox {
                    dhcpOn: switchDhcp.checked
                    width: (gridView.width)
                    height: 275/4
                    name: titleName
                    addressValue: value
                    onSetAddressChanged: {
                        // console.log("onSetAddressChanged:",name, " addressValue",addressValue)
                        if (name == "IP Address")
                            strIpAddress = setAddress
                        else if (name == "Gateway")
                            strGateway = setAddress
                        else if (name == "Netmark")
                            strSubnet = setAddress
                        else if (name == "Primary DNS")
                            strPriDNS = setAddress
                        else if (name == "Secondary DNS")
                            strSecDNS = setAddress
                    }
                }
            }
        }

    }

}
