import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtQuick.Controls.Styles 1.4
import QtQuick.Controls.Material 2.1
Item {
    id: settingItem
    property bool eth0EditLocalAddressConf: false
    
    property bool isHotspot: comboBox.currentIndex === 2
    
    property int eth0LocalIPAddress0: 0
    property int eth0LocalIPAddress1: 0
    property int eth0LocalIPAddress2: 0
    property int eth0LocalIPAddress3: 0
    
    property int eth0LocalSubnetmask: 0
    property int eth0LocalSubnetmask0: 0
    property int eth0LocalSubnetmask1: 0
    property int eth0LocalSubnetmask2: 0
    property int eth0LocalSubnetmask3: 0
    
    property int eth0LocalGateway0: 0
    property int eth0LocalGateway1: 0
    property int eth0LocalGateway2: 0
    property int eth0LocalGateway3: 0
    
    property int eth0LocalPriDNS0: 0
    property int eth0LocalPriDNS1: 0
    property int eth0LocalPriDNS2: 0
    property int eth0LocalPriDNS3: 0
    
    property int eth0LocalSecDNS0: 0
    property int eth0LocalSecDNS1: 0
    property int eth0LocalSecDNS2: 0
    property int eth0LocalSecDNS3: 0
    
    property int wlan0LocalIPAddress0: 0
    property int wlan0LocalIPAddress1: 0
    property int wlan0LocalIPAddress2: 0
    property int wlan0LocalIPAddress3: 0
    
    property int wlan0LocalSubnetmask: 0
    property int wlan0LocalSubnetmask0: 0
    property int wlan0LocalSubnetmask1: 0
    property int wlan0LocalSubnetmask2: 0
    property int wlan0LocalSubnetmask3: 0
    
    property int wlan0LocalGateway0: 0
    property int wlan0LocalGateway1: 0
    property int wlan0LocalGateway2: 0
    property int wlan0LocalGateway3: 0
    
    property int wlan0LocalPriDNS0: 0
    property int wlan0LocalPriDNS1: 0
    property int wlan0LocalPriDNS2: 0
    property int wlan0LocalPriDNS3: 0
    
    property int wlan0LocalSecDNS0: 0
    property int wlan0LocalSecDNS1: 0
    property int wlan0LocalSecDNS2: 0
    property int wlan0LocalSecDNS3: 0
    
    property int hotspotLocalIPAddress0: 0
    property int hotspotLocalIPAddress1: 0
    property int hotspotLocalIPAddress2: 0
    property int hotspotLocalIPAddress3: 0
    
    property int hotspotLocalSubnetmask: 0
    property int hotspotLocalSubnetmask0: 0
    property int hotspotLocalSubnetmask1: 0
    property int hotspotLocalSubnetmask2: 0
    property int hotspotLocalSubnetmask3: 0
    
    property int hotspotLocalGateway0: 0
    property int hotspotLocalGateway1: 0
    property int hotspotLocalGateway2: 0
    property int hotspotLocalGateway3: 0
    
    property int hotspotLocalPriDNS0: 0
    property int hotspotLocalPriDNS1: 0
    property int hotspotLocalPriDNS2: 0
    property int hotspotLocalPriDNS3: 0
    
    property int hotspotLocalSecDNS0: 0
    property int hotspotLocalSecDNS1: 0
    property int hotspotLocalSecDNS2: 0
    property int hotspotLocalSecDNS3: 0
    
    property string setLocalAddress: ""
    property alias eth0Subnetmask: eth0Subnetmask
    
    property string interfaceName: ""
    
    
    
    property int myNetworkIndex: 0
    property var myNetworkModel: [ "LAN", "Wifi", "Hotspot Wifi"]
    
    Material.theme: Material.Dark
    Material.accent: "#E91E63"
    
    Rectangle {
        id: rectangle1
        color: "#79262626"
        height: parent.height*1.2
        anchors.fill: parent
        

        Rectangle {
            id: rectangle6
            // color: "#79000000"
            color: "#79262626"
            height: parent.height*1.1
            anchors.fill: parent

            ColumnLayout {
                id: columnLayout1
                y: 0
                anchors.left: parent.left
                anchors.right: parent.right
                ColumnLayout {
                    id: columnLayout
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    spacing: 30
                    Text {
                        id: element
                        visible: true
                        color: "#ffffff"
                        text: "Local Network Setup"
                        font.pixelSize: 24
                        font.family: uiFamily
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        font.bold: true
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                    }
                    Layout.preferredHeight: 64
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: false
                    Rectangle {
                        id: rectangle
                        visible: false
                        color: "#00ffffff"
                        border.width: 0
                        clip: false
                        Button {
                            id: reloadIP
                            x: 545
                            width: 343
                            visible: true
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            onClicked: {
                                setLocalAddress = '{"menuID":"getNetworkInfo"}'
                                qmlCommand(setLocalAddress)
                            }
                            contentItem: Rectangle {
                                color: "#b326282b"
                                radius: height*0.05
                                anchors.fill: parent
                                Label {
                                    color: "#ccffffff"
                                    text: "RELOAD ADDRESS"
                                    font.family: uiFamily
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.top: parent.top
                                    font.pixelSize: 18
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                    font.capitalization: Font.AllUppercase
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                            anchors.horizontalCenter: parent.horizontalCenter
                            Layout.preferredWidth: 109
                            Layout.preferredHeight: 100
                            Layout.fillWidth: false
                            Layout.fillHeight: true
                            Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                        }
                        Layout.preferredHeight: 60
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                    }

                    ColumnLayout {
                        id: columnLayout2
                        Layout.fillHeight: false
                        Layout.fillWidth: true
                        Rectangle {
                            id: rectangle5
                            height: 396
                            visible: true
                            color: "#00000000"
                            radius: 5
                            border.width: 0
                            Layout.fillHeight: true
                            Label {
                                id: label4
                                width: 47
                                height: 209
                                text: qsTr("ETH0")
                                font.family: uiFamily
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.left: parent.left
                                anchors.top: parent.top
                                anchors.leftMargin: 5
                                horizontalAlignment: Text.AlignLeft
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                            }

                            ColumnLayout {
                                id: layoutButtom
                                width: 116
                                height: 40
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.rightMargin: 10
                                spacing: 0
                                ComboBox {
                                    id: comboBox
                                    font.pointSize: 14
                                    model: myNetworkModel
                                    currentIndex: myNetworkIndex
                                    font.family: uiFamily

                                    function getNameInModel(i) {
                                        if (!myNetworkModel || i < 0 || i >= myNetworkModel.length) return ""
                                        var it = myNetworkModel[i]
                                        return it
                                    }

                                    delegate: ItemDelegate {
                                        id: row
                                        width: ListView.view ? ListView.view.width : parent.width
                                        highlighted: (index === comboBox.currentIndex)

                                        background: Rectangle {
                                            anchors.fill: parent
                                            color: row.down    ? "#FF262626"   // กด: เข้มสุด
                                                 : row.hovered ? "#CC262626"   // โฮเวอร์: เข้ม
                                                 : "#99262626"                 // ปกติ: เทาเข้มโปร่ง ~60%
                                        }


                                        contentItem: Row {
                                            spacing: 8
                                            Text {
                                                text: comboBox.getNameInModel(index)   // <<<<< ใช้ index ของ delegate
                                                color: row.highlighted ? "#FFFFFF" : "#808080"
                                                elide: Text.ElideRight
                                            }
                                        }

                                        onClicked: {
                                            comboBox.currentIndex = index
                                            cbPopup.close()                   // << ปิดทันทีหลังเลือก
                                        }
                                    }

                                    // ปรับ popup เองเพื่อใส่ ScrollBar + เฟด + ลูกศร
                                    popup: Popup {
                                        id: cbPopup
                                        y: comboBox.height
                                        width: comboBox.width
                                        padding: 0
                                        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
                                        background: Rectangle {
                                            color: "#FF1E1E1E"
                                            radius: 6
                                            border.color: "#40FFFFFF"
                                            border.width: 1
                                        }

                                        contentItem: ListView {
                                            id: lv
                                            model: comboBox.model
                                            currentIndex: comboBox.currentIndex
                                            delegate: comboBox.delegate
                                            clip: true
                                            implicitHeight: Math.min(280, contentHeight)
                                            boundsBehavior: Flickable.StopAtBounds

                                            // สกอร์ลบาร์ให้เห็นชัด
                                            ScrollBar.vertical: ScrollBar {
                                                policy: ScrollBar.AlwaysOn
                                            }
                                        }

                                        // เฟดบน
                                        Rectangle {
                                            anchors.left: parent.left
                                            anchors.right: parent.right
                                            anchors.top: parent.top
                                            height: 14
                                            visible: lv.contentY > 0
                                            gradient: Gradient {
                                                GradientStop { position: 0.0; color: "#C0000000" }
                                                GradientStop { position: 1.0; color: "transparent" }
                                            }
                                        }
                                        // เฟดล่าง
                                        Rectangle {
                                            anchors.left: parent.left
                                            anchors.right: parent.right
                                            anchors.bottom: parent.bottom
                                            height: 14
                                            visible: lv.contentY < lv.contentHeight - lv.height - 1
                                            gradient: Gradient {
                                                GradientStop { position: 0.0; color: "transparent" }
                                                GradientStop { position: 1.0; color: "#C0000000" }
                                            }
                                        }
                                        // ลูกศรบน
                                        Text {
                                            text: "\u25B2"              // ▲
                                            color: "#FFFFFF"
                                            font.pixelSize: 10
                                            anchors.top: parent.top
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.topMargin: 2
                                            opacity: lv.contentY > 0 ? 0.8 : 0.0
                                            Behavior on opacity { NumberAnimation { duration: 150 } }
                                        }
                                        // ลูกศรล่าง
                                        Text {
                                            text: "\u25BC"              // ▼
                                            color: "#FFFFFF"
                                            font.pixelSize: 10
                                            anchors.bottom: parent.bottom
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            anchors.bottomMargin: 2
                                            opacity: lv.contentY < lv.contentHeight - lv.height - 1 ? 0.8 : 0.0
                                            Behavior on opacity { NumberAnimation { duration: 150 } }
                                        }
                                    }


                                    // popup.height: Math.min(3, model.length) * 55  // ปรับตามจำนวนและความสูง

                                    onCurrentIndexChanged: {
                                        let selectedValue = myNetworkModel[comboBox.currentIndex];
                                        console.log("currentIndex =", currentIndex)
                                        console.log("myNetworkModel value =", selectedValue)

                                        if(currentIndex === 0){

                                            console.log("onCurrentIndexChanged currentIndex == 0")

                                            eth0EditLocalAddressConf = eth0dhcpMethod

                                            eth0LocalIPAddress0 = parseInt(splitData(eth0CurrentIPAddress.split('.'),0))
                                            eth0LocalIPAddress1 = parseInt(splitData(eth0CurrentIPAddress.split('.'),1))
                                            eth0LocalIPAddress2 = parseInt(splitData(eth0CurrentIPAddress.split('.'),2))
                                            eth0LocalIPAddress3 = parseInt(splitData(eth0CurrentIPAddress.split('.'),3))

                                            eth0LocalSubnetmask0 = parseInt(splitData(eth0CurrentSubnet.split('.'),0))
                                            eth0LocalSubnetmask1 = parseInt(splitData(eth0CurrentSubnet.split('.'),1))
                                            eth0LocalSubnetmask2 = parseInt(splitData(eth0CurrentSubnet.split('.'),2))
                                            eth0LocalSubnetmask3 = parseInt(splitData(eth0CurrentSubnet.split('.'),3))

                                            eth0LocalGateway0 = parseInt(splitData(eth0CurrentGateway.split('.'),0))
                                            eth0LocalGateway1 = parseInt(splitData(eth0CurrentGateway.split('.'),1))
                                            eth0LocalGateway2 = parseInt(splitData(eth0CurrentGateway.split('.'),2))
                                            eth0LocalGateway3 = parseInt(splitData(eth0CurrentGateway.split('.'),3))

                                            eth0LocalPriDNS0 = parseInt(splitData(eth0CurrentPriDNS.split('.'),0))
                                            eth0LocalPriDNS1 = parseInt(splitData(eth0CurrentPriDNS.split('.'),1))
                                            eth0LocalPriDNS2 = parseInt(splitData(eth0CurrentPriDNS.split('.'),2))
                                            eth0LocalPriDNS3 = parseInt(splitData(eth0CurrentPriDNS.split('.'),3))

                                            eth0LocalSecDNS0 = parseInt(splitData(eth0CurrentSecDNS.split('.'),0))
                                            eth0LocalSecDNS1 = parseInt(splitData(eth0CurrentSecDNS.split('.'),1))
                                            eth0LocalSecDNS2 = parseInt(splitData(eth0CurrentSecDNS.split('.'),2))
                                            eth0LocalSecDNS3 = parseInt(splitData(eth0CurrentSecDNS.split('.'),3))

                                            label4.text = "ETH0"
                                            interfaceName = "eth0"

                                            eth0DHCP.checked = eth0EditLocalAddressConf

                                            eth0EditLocalAddressConf = false

                                            // laoutLocalAddress.enabled = eth0EditLocalAddressConf

                                            eth0IPAddress0.value = eth0LocalIPAddress0
                                            eth0IPAddress1.value = eth0LocalIPAddress1
                                            eth0IPAddress2.value = eth0LocalIPAddress2
                                            eth0IPAddress3.value = eth0LocalIPAddress3

                                            eth0Subnetmask0.value = eth0LocalSubnetmask0
                                            eth0Subnetmask1.value = eth0LocalSubnetmask1
                                            eth0Subnetmask2.value = eth0LocalSubnetmask2
                                            eth0Subnetmask3.value = eth0LocalSubnetmask3

                                            eth0Gateway0.value = eth0LocalGateway0
                                            eth0Gateway1.value = eth0LocalGateway1
                                            eth0Gateway2.value = eth0LocalGateway2
                                            eth0Gateway3.value = eth0LocalGateway3

                                            eth0PriDNS0.value = eth0LocalPriDNS0
                                            eth0PriDNS1.value = eth0LocalPriDNS1
                                            eth0PriDNS2.value = eth0LocalPriDNS2
                                            eth0PriDNS3.value = eth0LocalPriDNS3

                                            eth0SecDNS0.value = eth0LocalSecDNS0
                                            eth0SecDNS1.value = eth0LocalSecDNS1
                                            eth0SecDNS2.value = eth0LocalSecDNS2
                                            eth0SecDNS3.value = eth0LocalSecDNS3
                                        }
                                        else if(currentIndex === 1){

                                            console.log("onCurrentIndexChanged currentIndex == 1")
                                            eth0EditLocalAddressConf = wlan0dhcpMethod

                                            wlan0LocalIPAddress0 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),0))
                                            wlan0LocalIPAddress1 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),1))
                                            wlan0LocalIPAddress2 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),2))
                                            wlan0LocalIPAddress3 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),3))

                                            wlan0LocalSubnetmask0 = parseInt(splitData(wlan0CurrentSubnet.split('.'),0))
                                            wlan0LocalSubnetmask1 = parseInt(splitData(wlan0CurrentSubnet.split('.'),1))
                                            wlan0LocalSubnetmask2 = parseInt(splitData(wlan0CurrentSubnet.split('.'),2))
                                            wlan0LocalSubnetmask3 = parseInt(splitData(wlan0CurrentSubnet.split('.'),3))

                                            wlan0LocalGateway0 = parseInt(splitData(wlan0CurrentGateway.split('.'),0))
                                            wlan0LocalGateway1 = parseInt(splitData(wlan0CurrentGateway.split('.'),1))
                                            wlan0LocalGateway2 = parseInt(splitData(wlan0CurrentGateway.split('.'),2))
                                            wlan0LocalGateway3 = parseInt(splitData(wlan0CurrentGateway.split('.'),3))

                                            wlan0LocalPriDNS0 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),0))
                                            wlan0LocalPriDNS1 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),1))
                                            wlan0LocalPriDNS2 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),2))
                                            wlan0LocalPriDNS3 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),3))

                                            wlan0LocalSecDNS0 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),0))
                                            wlan0LocalSecDNS1 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),1))
                                            wlan0LocalSecDNS2 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),2))
                                            wlan0LocalSecDNS3 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),3))

                                            label4.text = "WLAN0"
                                            interfaceName = "wlan0"

                                            eth0DHCP.checked = eth0EditLocalAddressConf

                                            eth0EditLocalAddressConf = false

                                            // laoutLocalAddress.enabled = wlan0EditLocalAddressConf

                                            eth0IPAddress0.value = wlan0LocalIPAddress0
                                            eth0IPAddress1.value = wlan0LocalIPAddress1
                                            eth0IPAddress2.value = wlan0LocalIPAddress2
                                            eth0IPAddress3.value = wlan0LocalIPAddress3

                                            eth0Subnetmask0.value = wlan0LocalSubnetmask0
                                            eth0Subnetmask1.value = wlan0LocalSubnetmask1
                                            eth0Subnetmask2.value = wlan0LocalSubnetmask2
                                            eth0Subnetmask3.value = wlan0LocalSubnetmask3

                                            eth0Gateway0.value = wlan0LocalGateway0
                                            eth0Gateway1.value = wlan0LocalGateway1
                                            eth0Gateway2.value = wlan0LocalGateway2
                                            eth0Gateway3.value = wlan0LocalGateway3

                                            eth0PriDNS0.value = wlan0LocalPriDNS0
                                            eth0PriDNS1.value = wlan0LocalPriDNS1
                                            eth0PriDNS2.value = wlan0LocalPriDNS2
                                            eth0PriDNS3.value = wlan0LocalPriDNS3

                                            eth0SecDNS0.value = wlan0LocalSecDNS0
                                            eth0SecDNS1.value = wlan0LocalSecDNS1
                                            eth0SecDNS2.value = wlan0LocalSecDNS2
                                            eth0SecDNS3.value = wlan0LocalSecDNS3
                                        }
                                        else if(currentIndex === 2){

                                            eth0EditLocalAddressConf = hotspotdhcpMethod

                                            hotspotLocalIPAddress0 = parseInt(splitData(hotspotCurrentIPAddress.split('.'),0))
                                            hotspotLocalIPAddress1 = parseInt(splitData(hotspotCurrentIPAddress.split('.'),1))
                                            hotspotLocalIPAddress2 = parseInt(splitData(hotspotCurrentIPAddress.split('.'),2))
                                            hotspotLocalIPAddress3 = parseInt(splitData(hotspotCurrentIPAddress.split('.'),3))

                                            hotspotLocalSubnetmask0 = parseInt(splitData(hotspotCurrentSubnet.split('.'),0))
                                            hotspotLocalSubnetmask1 = parseInt(splitData(hotspotCurrentSubnet.split('.'),1))
                                            hotspotLocalSubnetmask2 = parseInt(splitData(hotspotCurrentSubnet.split('.'),2))
                                            hotspotLocalSubnetmask3 = parseInt(splitData(hotspotCurrentSubnet.split('.'),3))

                                            hotspotLocalGateway0 = parseInt(splitData(hotspotCurrentGateway.split('.'),0))
                                            hotspotLocalGateway1 = parseInt(splitData(hotspotCurrentGateway.split('.'),1))
                                            hotspotLocalGateway2 = parseInt(splitData(hotspotCurrentGateway.split('.'),2))
                                            hotspotLocalGateway3 = parseInt(splitData(hotspotCurrentGateway.split('.'),3))

                                            hotspotLocalPriDNS0 = parseInt(splitData(hotspotCurrentPriDNS.split('.'),0))
                                            hotspotLocalPriDNS1 = parseInt(splitData(hotspotCurrentPriDNS.split('.'),1))
                                            hotspotLocalPriDNS2 = parseInt(splitData(hotspotCurrentPriDNS.split('.'),2))
                                            hotspotLocalPriDNS3 = parseInt(splitData(hotspotCurrentPriDNS.split('.'),3))

                                            hotspotLocalSecDNS0 = parseInt(splitData(hotspotCurrentSecDNS.split('.'),0))
                                            hotspotLocalSecDNS1 = parseInt(splitData(hotspotCurrentSecDNS.split('.'),1))
                                            hotspotLocalSecDNS2 = parseInt(splitData(hotspotCurrentSecDNS.split('.'),2))
                                            hotspotLocalSecDNS3 = parseInt(splitData(hotspotCurrentSecDNS.split('.'),3))

                                            console.log("onCurrentIndexChanged currentIndex == 2")

                                            eth0EditLocalAddressConf = false

                                            label4.text = "AP"

                                            eth0DHCP.checked = false

                                            eth0IPAddress0.value = hotspotLocalIPAddress0
                                            eth0IPAddress1.value = hotspotLocalIPAddress1
                                            eth0IPAddress2.value = hotspotLocalIPAddress2
                                            eth0IPAddress3.value = hotspotLocalIPAddress3

                                            eth0Subnetmask0.value = hotspotLocalSubnetmask0
                                            eth0Subnetmask1.value = hotspotLocalSubnetmask1
                                            eth0Subnetmask2.value = hotspotLocalSubnetmask2
                                            eth0Subnetmask3.value = hotspotLocalSubnetmask3

                                            eth0Gateway0.value = hotspotLocalGateway0
                                            eth0Gateway1.value = hotspotLocalGateway1
                                            eth0Gateway2.value = hotspotLocalGateway2
                                            eth0Gateway3.value = hotspotLocalGateway3

                                            eth0PriDNS0.value = hotspotLocalPriDNS0
                                            eth0PriDNS1.value = hotspotLocalPriDNS1
                                            eth0PriDNS2.value = hotspotLocalPriDNS2
                                            eth0PriDNS3.value = hotspotLocalPriDNS3

                                            eth0SecDNS0.value = hotspotLocalSecDNS0
                                            eth0SecDNS1.value = hotspotLocalSecDNS1
                                            eth0SecDNS2.value = hotspotLocalSecDNS2
                                            eth0SecDNS3.value = hotspotLocalSecDNS3

                                            interfaceName = "Hotspot"
                                        }


                                        // // console.log("or simply currentText =", comboBox.currentText)
                                        // let jsonData = {
                                        //     menuID: "ScreenBlank",
                                        //     ScreenBlank: currentIndex
                                        // };
                                        // let jsonString = JSON.stringify(jsonData);
                                        // qmlCommand(jsonString);
                                    }
                                }

                                Switch {
                                    id: eth0DHCP
                                    text: qsTr("DHCP")
                                    font.family: uiFamily
                                    font.pointSize: 12
                                    enabled: eth0EditLocalAddressConf
                                    checked: eth0dhcpMethod
                                    Layout.preferredWidth: 100
                                    Layout.preferredHeight: 60
                                    Layout.fillWidth: true
                                }

                                ToolButton {
                                    id: eth0EditLocalAddress
                                    visible: true
                                    onClicked: {
                                        console.log("before eth0EditLocalAddress",eth0EditLocalAddressConf)
                                        eth0EditLocalAddressConf = (!eth0EditLocalAddressConf)
                                        console.log("after eth0EditLocalAddress",eth0EditLocalAddressConf)
                                    }
                                    contentItem: Rectangle {
                                        id: rectangle2
                                        color: "#b326282b"
                                        radius: height*0.05
                                        anchors.fill: parent
                                        Label {
                                            color: "#ccffffff"
                                            text: eth0EditLocalAddressConf ? qsTr("CANCEL") : qsTr("EDIT")
                                            anchors.verticalCenter: parent.verticalCenter
                                            anchors.top: parent.top
                                            font.pixelSize: 18
                                            font.family: uiFamily
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                            font.capitalization: Font.AllUppercase
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }
                                    }
                                    Layout.preferredHeight: 60
                                    Layout.fillWidth: true
                                    Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                                }

                                ToolButton {
                                    id: eth0SaveLocalAddress
                                    visible: true
                                    onClicked: {

                                        if(interfaceName === "Hotspot"){
                                            var strIpAddress = eth0IPAddress0.value.toFixed(0).toString()+"."+eth0IPAddress1.value.toFixed(0).toString()+"." +eth0IPAddress2.value.toFixed(0).toString()+"."+eth0IPAddress3.value.toFixed(0).toString()
                                            //                            var strSubnet = eth0Subnetmask.value.toFixed(0).toString();
                                            var strSubnet =  eth0Subnetmask0.value.toFixed(0).toString()+"."+eth0Subnetmask1.value.toFixed(0).toString()+"."+eth0Subnetmask2.value.toFixed(0).toString()+"."+eth0Subnetmask3.value.toFixed(0).toString()
                                            var strGateway = eth0Gateway0.value.toFixed(0).toString()+"."+eth0Gateway1.value.toFixed(0).toString()+"."+eth0Gateway2.value.toFixed(0).toString()+"."+eth0Gateway3.value.toFixed(0).toString()
                                            var strPriDNS = eth0PriDNS0.value.toFixed(0).toString()+"."+eth0PriDNS1.value.toFixed(0).toString()+"."+eth0PriDNS2.value.toFixed(0).toString()+"."+eth0PriDNS3.value.toFixed(0).toString()
                                            var strSecDNS = eth0SecDNS0.value.toFixed(0).toString()+"."+eth0SecDNS1.value.toFixed(0).toString()+"."+eth0SecDNS2.value.toFixed(0).toString()+"."+eth0SecDNS3.value.toFixed(0).toString()
                                            var ssid = hotspotSsid
                                            var password = hotspotPass
                                            setLocalAddress = '{"menuID":"updateLocalNetworkHotspot","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "ssid":"'+ ssid +'", "password":"'+ password +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        if(interfaceName === "wlan0"){
                                            var strIpAddress = eth0IPAddress0.value.toFixed(0).toString()+"."+eth0IPAddress1.value.toFixed(0).toString()+"." +eth0IPAddress2.value.toFixed(0).toString()+"."+eth0IPAddress3.value.toFixed(0).toString()
                                            //                            var strSubnet = eth0Subnetmask.value.toFixed(0).toString();
                                            var strSubnet =  eth0Subnetmask0.value.toFixed(0).toString()+"."+eth0Subnetmask1.value.toFixed(0).toString()+"."+eth0Subnetmask2.value.toFixed(0).toString()+"."+eth0Subnetmask3.value.toFixed(0).toString()
                                            var strGateway = eth0Gateway0.value.toFixed(0).toString()+"."+eth0Gateway1.value.toFixed(0).toString()+"."+eth0Gateway2.value.toFixed(0).toString()+"."+eth0Gateway3.value.toFixed(0).toString()
                                            var strPriDNS = eth0PriDNS0.value.toFixed(0).toString()+"."+eth0PriDNS1.value.toFixed(0).toString()+"."+eth0PriDNS2.value.toFixed(0).toString()+"."+eth0PriDNS3.value.toFixed(0).toString()
                                            var strSecDNS = eth0SecDNS0.value.toFixed(0).toString()+"."+eth0SecDNS1.value.toFixed(0).toString()+"."+eth0SecDNS2.value.toFixed(0).toString()+"."+eth0SecDNS3.value.toFixed(0).toString()
                                            setLocalAddress = '{"menuID":"updateLocalNetworkWifi","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        else{
                                            var strIpAddress = eth0IPAddress0.value.toFixed(0).toString()+"."+eth0IPAddress1.value.toFixed(0).toString()+"." +eth0IPAddress2.value.toFixed(0).toString()+"."+eth0IPAddress3.value.toFixed(0).toString()
                                            //                            var strSubnet = eth0Subnetmask.value.toFixed(0).toString();
                                            var strSubnet =  eth0Subnetmask0.value.toFixed(0).toString()+"."+eth0Subnetmask1.value.toFixed(0).toString()+"."+eth0Subnetmask2.value.toFixed(0).toString()+"."+eth0Subnetmask3.value.toFixed(0).toString()
                                            var strGateway = eth0Gateway0.value.toFixed(0).toString()+"."+eth0Gateway1.value.toFixed(0).toString()+"."+eth0Gateway2.value.toFixed(0).toString()+"."+eth0Gateway3.value.toFixed(0).toString()
                                            var strPriDNS = eth0PriDNS0.value.toFixed(0).toString()+"."+eth0PriDNS1.value.toFixed(0).toString()+"."+eth0PriDNS2.value.toFixed(0).toString()+"."+eth0PriDNS3.value.toFixed(0).toString()
                                            var strSecDNS = eth0SecDNS0.value.toFixed(0).toString()+"."+eth0SecDNS1.value.toFixed(0).toString()+"."+eth0SecDNS2.value.toFixed(0).toString()+"."+eth0SecDNS3.value.toFixed(0).toString()
                                            setLocalAddress = '{"menuID":"updateLocalNetwork","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        eth0EditLocalAddressConf = false
                                        stackView.pop()
                                        listView.currentIndex = -1
                                        eth0dhcpMethod = eth0DHCP.checked
                                    }
                                    enabled: eth0EditLocalAddressConf
                                    contentItem: Rectangle {
                                        color: "#b326282b"
                                        radius: height*0.05
                                        anchors.fill: parent
                                        Label {
                                            color: eth0EditLocalAddressConf ? "#ccffffff" :"#55ffffff"
                                            text: qsTr("SAVE")
                                            font.family: uiFamily
                                            anchors.verticalCenter: parent.verticalCenter
                                            anchors.top: parent.top
                                            font.pixelSize: 18
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                            font.capitalization: Font.AllUppercase
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }
                                    }
                                    Layout.preferredWidth: 109
                                    Layout.preferredHeight: 60
                                    Layout.fillWidth: true
                                    Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                                }

                                clip: true
                            }

                            RowLayout {
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.leftMargin: 76
                                anchors.rightMargin: 177
                                anchors.topMargin: 10
                                anchors.bottomMargin: 10
                                spacing: 10
                                ColumnLayout {
                                    visible: (eth0dhcpMethod == true) & eth0EditLocalAddressConf&(eth0DHCP.checked == true) || ((eth0dhcpMethod == true) & (eth0EditLocalAddressConf == false))
                                    spacing: 10
                                    Label {
                                        id: label
                                        text: qsTr("IP Address:")
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: label1
                                        text: qsTr("Subnet:")
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: label2
                                        text: qsTr("Gateway:")
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: label3
                                        text: qsTr("DNS:")
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: label5
                                        text: qsTr("MAC Address:")
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }
                                    Layout.preferredWidth: 60
                                    Layout.fillHeight: true
                                }

                                ColumnLayout {
                                    visible: (eth0dhcpMethod == true) & eth0EditLocalAddressConf&(eth0DHCP.checked == true) || ((eth0dhcpMethod == true) & (eth0EditLocalAddressConf == false))
                                    spacing: 10
                                    Label {
                                        id: dhcponIpaddress
                                        text: eth0CurrentIPAddress
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: dhcponSubnet
                                        text: eth0CurrentSubnet
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: dhcponGateway
                                        text: eth0CurrentGateway
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: dhcponDNS
                                        text: eth0CurrentPriDNS + " " + eth0CurrentSecDNS
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }

                                    Label {
                                        id: dhcponMAC
                                        text: eth0MacAddress
                                        font.family: uiFamily
                                        font.pixelSize: 18
                                        Layout.fillHeight: true
                                    }
                                    Layout.preferredWidth: 60
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                }

                                ColumnLayout {
                                    id: laoutLocalAddress
                                    visible: (eth0dhcpMethod == false) || eth0EditLocalAddressConf&(eth0DHCP.checked == false)
                                    spacing: 10
                                    enabled: eth0EditLocalAddressConf&(eth0DHCP.checked == false)
                                    RowLayout {
                                        spacing: 10
                                        Rectangle {
                                            id: groupBoxAddress4
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            enabled: eth0EditLocalAddressConf
                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20
                                                SpinBox {
                                                    id: eth0IPAddress0
                                                    value: eth0LocalIPAddress0
                                                    font.pixelSize: 17
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    Layout.fillHeight: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0IPAddress1
                                                    value: eth0LocalIPAddress1
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    Layout.fillHeight: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0IPAddress2
                                                    value: eth0LocalIPAddress2
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    Layout.fillHeight: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0IPAddress3
                                                    value: eth0LocalIPAddress3
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    Layout.fillHeight: false
                                                    to: 255
                                                    from: 0
                                                }
                                            }

                                            Label {
                                                id: lableIPAddress
                                                color: "#a5ffffff"
                                                text: qsTr("IP Address")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                horizontalAlignment: Text.AlignLeft
                                                lineHeight: 0.9
                                                z: -1
                                            }
                                            Layout.preferredHeight: 50
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                        }

                                        Rectangle {
                                            id: groupBoxAddress7
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            enabled: eth0EditLocalAddressConf
                                            Label {
                                                id: lableNetmask
                                                color: "#a5ffffff"
                                                text: qsTr("Subnet Mask")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                lineHeight: 0.9
                                                z: -1
                                            }

                                            RowLayout {
                                                id: rowLayout
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20
                                                SpinBox {
                                                    id: eth0Subnetmask
                                                    visible: false
                                                    value: eth0LocalSubnetmask
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                                                    to: 32
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0Subnetmask0
                                                    visible: true
                                                    value: eth0LocalSubnetmask0
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0Subnetmask1
                                                    visible: true
                                                    value: eth0LocalSubnetmask1
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0Subnetmask2
                                                    visible: true
                                                    value: eth0LocalSubnetmask2
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0Subnetmask3
                                                    visible: true
                                                    value: eth0LocalSubnetmask3
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }
                                            }
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                        }
                                        Layout.rowSpan: 2
                                        Layout.preferredWidth: 420
                                        Layout.preferredHeight: 50
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                    }

                                    Rectangle {
                                        id: gateway0
                                        width: 250
                                        color: "#19000000"
                                        border.color: "#4cffffff"
                                        enabled: eth0EditLocalAddressConf
                                        Label {
                                            id: lableGateway
                                            color: "#a5ffffff"
                                            text: qsTr("Gateway")
                                            font.family: uiFamily
                                            anchors.fill: parent
                                            anchors.leftMargin: 5
                                            lineHeight: 0.9
                                            z: -1
                                        }

                                        RowLayout {
                                            anchors.fill: parent
                                            anchors.leftMargin: 5
                                            anchors.rightMargin: 5
                                            anchors.bottomMargin: -20
                                            SpinBox {
                                                id: eth0Gateway0
                                                value: eth0LocalGateway0
                                                font.pixelSize: 18
                                                font.family: uiFamily
                                                up.indicator.width: 0
                                                up.indicator.visible: false
                                                editable: true
                                                down.indicator.width: 0
                                                down.indicator.visible: false
                                                Layout.preferredWidth: 56
                                                Layout.preferredHeight: 50
                                                Layout.fillWidth: false
                                                to: 255
                                                from: 0
                                            }

                                            SpinBox {
                                                id: eth0Gateway1
                                                value: eth0LocalGateway1
                                                font.pixelSize: 18
                                                font.family: uiFamily
                                                up.indicator.width: 0
                                                up.indicator.visible: false
                                                editable: true
                                                down.indicator.width: 0
                                                down.indicator.visible: false
                                                Layout.preferredWidth: 56
                                                Layout.preferredHeight: 50
                                                Layout.fillWidth: false
                                                to: 255
                                                from: 0
                                            }

                                            SpinBox {
                                                id: eth0Gateway2
                                                value: eth0LocalGateway2
                                                font.pixelSize: 18
                                                font.family: uiFamily
                                                up.indicator.width: 0
                                                up.indicator.visible: false
                                                editable: true
                                                down.indicator.width: 0
                                                down.indicator.visible: false
                                                Layout.preferredWidth: 56
                                                Layout.preferredHeight: 50
                                                Layout.fillWidth: false
                                                to: 255
                                                from: 0
                                            }

                                            SpinBox {
                                                id: eth0Gateway3
                                                value: eth0LocalGateway3
                                                font.pixelSize: 18
                                                font.family: uiFamily
                                                up.indicator.width: 0
                                                up.indicator.visible: false
                                                editable: true
                                                down.indicator.width: 0
                                                down.indicator.visible: false
                                                Layout.preferredWidth: 56
                                                Layout.preferredHeight: 50
                                                Layout.fillWidth: false
                                                to: 255
                                                from: 0
                                            }
                                        }
                                        Layout.preferredWidth: (parent.width/2)-5
                                        Layout.preferredHeight: 50
                                        Layout.fillWidth: false
                                        Layout.fillHeight: true
                                    }

                                    RowLayout {
                                        spacing: 10
                                        Rectangle {
                                            id: groupBoxAddress19
                                            width: 250
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            // enabled: eth0EditLocalAddressConf
                                            enabled: !isHotspot && eth0EditLocalAddressConf
                                            visible: !isHotspot
                                            Label {
                                                id: lableDNS1
                                                color: "#a5ffffff"
                                                text: qsTr("DNS1")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                lineHeight: 0.9
                                                z: -1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20
                                                SpinBox {
                                                    id: eth0PriDNS0
                                                    value: eth0LocalPriDNS0
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0PriDNS1
                                                    value: eth0LocalPriDNS1
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0PriDNS2
                                                    value: eth0LocalPriDNS2
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0PriDNS3
                                                    value: eth0LocalPriDNS3
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }
                                            }
                                            Layout.preferredWidth: groupBoxAddress4.width
                                            Layout.preferredHeight: 50
                                            Layout.fillHeight: true
                                        }

                                        Rectangle {
                                            id: groupBoxAddress20
                                            width: 250
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            // enabled: eth0EditLocalAddressConf
                                            enabled: !isHotspot && eth0EditLocalAddressConf
                                            visible: !isHotspot
                                            Label {
                                                id: lableDNS2
                                                color: "#a5ffffff"
                                                text: qsTr("DNS2")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                lineHeight: 0.9
                                                z: -1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20
                                                SpinBox {
                                                    id: eth0SecDNS0
                                                    value: eth0LocalSecDNS0
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0SecDNS1
                                                    value: eth0LocalSecDNS1
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0SecDNS2
                                                    value: eth0LocalSecDNS2
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }

                                                SpinBox {
                                                    id: eth0SecDNS3
                                                    value: eth0LocalSecDNS3
                                                    font.pixelSize: 18
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    editable: true
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    Layout.preferredWidth: 56
                                                    Layout.preferredHeight: 50
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                }
                                            }
                                            Layout.preferredHeight: 50
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                        }

                                        // ===== SSID (แทน DNS1 ตอน Hotspot) =====
                                        Rectangle {
                                            id: groupBoxSSID
                                            width: 250
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            enabled: isHotspot   // ให้กรอกได้เสมอเมื่อเป็น Hotspot
                                            visible: isHotspot

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("SSID")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                lineHeight: 0.9
                                                z: -1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20
                                                TextField {
                                                    id: hotspotSsidField
                                                    font.pixelSize: 18
                                                    placeholderText: "MyHotspot"
                                                    text: hotspotSsid
                                                    font.family: uiFamily
                                                    onTextChanged: hotspotSsid = text
                                                    Layout.fillWidth: true
                                                    Layout.preferredHeight: 50
                                                }
                                            }

                                            Layout.preferredWidth: groupBoxAddress4.width
                                            Layout.preferredHeight: 50
                                            Layout.fillHeight: true
                                        }

                                        // ===== Password (แทน DNS2 ตอน Hotspot) =====
                                        Rectangle {
                                            id: groupBoxPassword
                                            width: 250
                                            color: "#19000000"
                                            border.color: "#4cffffff"
                                            enabled: isHotspot
                                            visible: isHotspot

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("Password")
                                                font.family: uiFamily
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                lineHeight: 0.9
                                                z: -1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 5
                                                anchors.rightMargin: 5
                                                anchors.bottomMargin: -20

                                                TextField {
                                                    id: hotspotPassField
                                                    font.pixelSize: 18
                                                    placeholderText: "••••••••"
                                                    font.family: uiFamily
                                                    echoMode: TextInput.Password
                                                    text: hotspotPass          // คง binding เดิมของคุณ
                                                    onTextChanged: hotspotPass = text
                                                    Layout.fillWidth: true
                                                    Layout.preferredHeight: 50
                                                }

                                                ToolButton {
                                                    id: eyeBtn
                                                    icon.source: hotspotPassField.echoMode === TextInput.Password ? "qrc:/png/view.png" : "qrc:/png/hide.png"
                                                    onClicked: {
                                                        hotspotPassField.echoMode =
                                                                (hotspotPassField.echoMode === TextInput.Password) ? TextInput.Normal
                                                                                                                   : TextInput.Password
                                                    }
                                                }
                                            }

                                            Layout.preferredHeight: 50
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                        }

                                        Layout.rowSpan: 2
                                        Layout.preferredWidth: 420
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                    }
                                    Layout.preferredWidth: 640
                                    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                                }
                                clip: true
                            }
                            Layout.preferredWidth: 1024
                            Layout.preferredHeight: 250
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                        }

                        Rectangle {
                            id: rectangle4
                            visible: false
                            color: "#00ffffff"
                            Label {
                                id: label6
                                x: 10
                                text: qsTr("NTP")
                                font.family: uiFamily
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.topMargin: 0
                                horizontalAlignment: Text.AlignLeft
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                            }

                            Rectangle {
                                id: rectangle3
                                x: 460
                                width: groupBoxAddress20.width
                                visible: true
                                color: "#00ffffff"
                                border.color: "#4cffffff"
                                border.width: 1
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.rightMargin: 177
                                TextField {
                                    id: textEdit
                                    font.family: uiFamily
                                    text: qsTr("Text Edit")
                                    anchors.fill: parent
                                    font.pixelSize: 12
                                    font.weight: Font.Light
                                }
                            }

                            ToolButton {
                                id: updateNtpServerButtom
                                x: 858
                                width: layoutButtom.width
                                visible: true
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.rightMargin: 10
                                anchors.topMargin: 0
                                enabled: eth0EditLocalAddressConf
                                contentItem: Rectangle {
                                    color: "#b326282b"
                                    radius: height*0.05
                                    anchors.fill: parent
                                    Label {
                                        color: eth0EditLocalAddressConf ? "#ccffffff" :"#55ffffff"
                                        text: qsTr("SAVE")
                                        font.family: uiFamily
                                        anchors.verticalCenter: parent.verticalCenter
                                        anchors.top: parent.top
                                        font.pixelSize: 18
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                        font.capitalization: Font.AllUppercase
                                        anchors.horizontalCenter: parent.horizontalCenter
                                    }
                                }
                            }
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 200
                            Layout.fillWidth: true
                        }
                    }

                }
            }
        }

    }

    Timer {
        id: getNetworkInfo
        interval: 5000
        running: false
        repeat: false
        onTriggered: {
            setLocalAddress = '{"menuID":"getNetworkInfo"}'
            qmlCommand(setLocalAddress)
        }
    }

    
    Component.onCompleted: {
        
        getNetworkInfo.start()
        
        console.log("Component.onCompleted")
        if (eth0dhcpMethod == true){
            
        }
        else
        {
            try {
                if (eth0CurrentIPAddress != ""){
                    eth0LocalIPAddress0 = parseInt(splitData(eth0CurrentIPAddress.split('.'),0))
                    eth0LocalIPAddress1 = parseInt(splitData(eth0CurrentIPAddress.split('.'),1))
                    eth0LocalIPAddress2 = parseInt(splitData(eth0CurrentIPAddress.split('.'),2))
                    eth0LocalIPAddress3 = parseInt(splitData(eth0CurrentIPAddress.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (eth0CurrentSubnet != ""){
                    //                    eth0LocalSubnetmask = eth0CurrentSubnet
                    eth0LocalSubnetmask0 = parseInt(splitData(eth0CurrentSubnet.split('.'),0))
                    eth0LocalSubnetmask1 = parseInt(splitData(eth0CurrentSubnet.split('.'),1))
                    eth0LocalSubnetmask2 = parseInt(splitData(eth0CurrentSubnet.split('.'),2))
                    eth0LocalSubnetmask3 = parseInt(splitData(eth0CurrentSubnet.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (eth0CurrentGateway != ""){
                    eth0LocalGateway0 = parseInt(splitData(eth0CurrentGateway.split('.'),0))
                    eth0LocalGateway1 = parseInt(splitData(eth0CurrentGateway.split('.'),1))
                    eth0LocalGateway2 = parseInt(splitData(eth0CurrentGateway.split('.'),2))
                    eth0LocalGateway3 = parseInt(splitData(eth0CurrentGateway.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (eth0CurrentPriDNS != ""){
                    eth0LocalPriDNS0 = parseInt(splitData(eth0CurrentPriDNS.split('.'),0))
                    eth0LocalPriDNS1 = parseInt(splitData(eth0CurrentPriDNS.split('.'),1))
                    eth0LocalPriDNS2 = parseInt(splitData(eth0CurrentPriDNS.split('.'),2))
                    eth0LocalPriDNS3 = parseInt(splitData(eth0CurrentPriDNS.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (eth0CurrentSecDNS != ""){
                    eth0LocalSecDNS0 = parseInt(splitData(eth0CurrentSecDNS.split('.'),0))
                    eth0LocalSecDNS1 = parseInt(splitData(eth0CurrentSecDNS.split('.'),1))
                    eth0LocalSecDNS2 = parseInt(splitData(eth0CurrentSecDNS.split('.'),2))
                    eth0LocalSecDNS3 = parseInt(splitData(eth0CurrentSecDNS.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            
            //wlan0
            try {
                if (wlan0CurrentIPAddress != ""){
                    wlan0LocalIPAddress0 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),0))
                    wlan0LocalIPAddress1 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),1))
                    wlan0LocalIPAddress2 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),2))
                    wlan0LocalIPAddress3 = parseInt(splitData(wlan0CurrentIPAddress.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (wlan0CurrentSubnet != ""){
                    //                    eth0LocalSubnetmask = eth0CurrentSubnet
                    wlan0LocalSubnetmask0 = parseInt(splitData(wlan0CurrentSubnet.split('.'),0))
                    wlan0LocalSubnetmask1 = parseInt(splitData(wlan0CurrentSubnet.split('.'),1))
                    wlan0LocalSubnetmask2 = parseInt(splitData(wlan0CurrentSubnet.split('.'),2))
                    wlan0LocalSubnetmask3 = parseInt(splitData(wlan0CurrentSubnet.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (wlan0CurrentGateway != ""){
                    wlan0LocalGateway0 = parseInt(splitData(wlan0CurrentGateway.split('.'),0))
                    wlan0LocalGateway1 = parseInt(splitData(wlan0CurrentGateway.split('.'),1))
                    wlan0LocalGateway2 = parseInt(splitData(wlan0CurrentGateway.split('.'),2))
                    wlan0LocalGateway3 = parseInt(splitData(wlan0CurrentGateway.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (wlan0CurrentPriDNS != ""){
                    wlan0LocalPriDNS0 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),0))
                    wlan0LocalPriDNS1 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),1))
                    wlan0LocalPriDNS2 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),2))
                    wlan0LocalPriDNS3 = parseInt(splitData(wlan0CurrentPriDNS.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
            try {
                if (wlan0CurrentSecDNS != ""){
                    wlan0LocalSecDNS0 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),0))
                    wlan0LocalSecDNS1 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),1))
                    wlan0LocalSecDNS2 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),2))
                    wlan0LocalSecDNS3 = parseInt(splitData(wlan0CurrentSecDNS.split('.'),3))
                }
            }
            catch(error)
            {
                
            }
        }
    }
    
    
    
    
    
    
    Keys.onReleased: {
        if ((event.key === Qt.Key_Return) || (event.key === 46) || (event.key === 32))
        {
            if (eth0IPAddress0.focus)
                eth0IPAddress1.focus = true
            else if (eth0IPAddress1.focus)
                eth0IPAddress2.focus = true
            else if (eth0IPAddress2.focus)
                eth0IPAddress3.focus = true
            else if (eth0IPAddress3.focus)
                eth0Subnetmask0.focus = true
            else if (eth0Subnetmask0.focus)
                eth0Subnetmask1.focus = true
            else if (eth0Subnetmask1.focus)
                eth0Subnetmask2.focus = true
            else if (eth0Subnetmask2.focus)
                eth0Subnetmask3.focus = true
            else if (eth0Subnetmask3.focus)
                eth0Gateway0.focus = true
            else if (eth0Gateway0.focus)
                eth0Gateway1.focus = true
            else if (eth0Gateway1.focus)
                eth0Gateway2.focus = true
            else if (eth0Gateway2.focus)
                eth0Gateway3.focus = true
            else if (eth0Gateway3.focus)
                eth0PriDNS0.focus = true
            else if (eth0PriDNS0.focus)
                eth0PriDNS1.focus = true
            else if (eth0PriDNS1.focus)
                eth0PriDNS2.focus = true
            else if (eth0PriDNS2.focus)
                eth0PriDNS3.focus = true
            else if (eth0PriDNS3.focus)
                eth0SecDNS0.focus = true
            else if (eth0SecDNS0.focus)
                eth0SecDNS1.focus = true
            else if (eth0SecDNS1.focus)
                eth0SecDNS2.focus = true
            else if (eth0SecDNS2.focus)
                eth0SecDNS3.focus = true
            
        }
    }
    
}
/*##^##
Designer {
    D{i:0;autoSize:true;height:800;width:1024}
}
##^##*/
