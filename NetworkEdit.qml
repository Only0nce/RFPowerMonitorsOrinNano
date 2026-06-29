import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtQml 2.15
import QtQuick.Controls.Styles 1.4
import QtQuick.Controls.Material 2.1
Item {
    id: settingItem

    // รับ reference จาก main.qml เพื่อใช้ locationModel เดิม ไม่สร้าง model ซ้ำในไฟล์นี้
    property var appWindow: null

    property bool eth0EditLocalAddressConf: false

    property bool isHotspot: selectedNetworkKey() === "hotspot"
    property bool isNtp: selectedNetworkKey() === "ntp"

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

    property int ntpAddress1: 0
    property int ntpAddress2: 0
    property int ntpAddress3: 0
    property int ntpAddress4: 0

    property int ntpServer1_0: 0
    property int ntpServer1_1: 0
    property int ntpServer1_2: 0
    property int ntpServer1_3: 0

    property int ntpServer2_0: 0
    property int ntpServer2_1: 0
    property int ntpServer2_2: 0
    property int ntpServer2_3: 0

    property int ntpServer3_0: 0
    property int ntpServer3_1: 0
    property int ntpServer3_2: 0
    property int ntpServer3_3: 0

    property int ntpServer4_0: 0
    property int ntpServer4_1: 0
    property int ntpServer4_2: 0
    property int ntpServer4_3: 0

    // property string setNtpAddress: ""
    // property string setLocationAddress: ""
    property string setLocalAddress: ""
    property alias eth0Subnetmask: eth0Subnetmask

    property string interfaceName: ""

    property int myNetworkIndex: 0
    property var myNetworkModel: buildNetworkModel()

    function hasWifiFeature() {
        return appWindow && appWindow.featureWifi === true
    }

    function hasHotspotFeature() {
        return appWindow && appWindow.featureHotspot === true
    }

    function buildNetworkModel() {
        var model = [ "LAN" ]

        if (hasWifiFeature()) {
            model.push("Wifi")
        }

        if (hasHotspotFeature()) {
            model.push("Hotspot Wifi")
        }

        model.push("NTP")
        return model
    }

    function networkNameToKey(name) {
        if (name === "LAN") return "eth0"
        if (name === "Wifi") return "wlan0"
        if (name === "Hotspot Wifi") return "hotspot"
        if (name === "NTP") return "ntp"
        return "eth0"
    }

    function selectedNetworkName() {
        if (!myNetworkModel || myNetworkModel.length <= 0) return "LAN"

        var idx = 0
        try {
            idx = comboBox.currentIndex
        } catch (error) {
            idx = myNetworkIndex
        }

        if (idx < 0 || idx >= myNetworkModel.length) idx = 0
        return myNetworkModel[idx]
    }

    function selectedNetworkKey() {
        return networkNameToKey(selectedNetworkName())
    }

    function normalizedNetworkIndex(requestedIndex) {
        if (!myNetworkModel || myNetworkModel.length <= 0) return 0

        // Old database/UI index mapping:
        // 0=LAN, 1=Wifi, 2=Hotspot Wifi, 3=NTP.
        // When WiFi is disabled, map old NTP index 3 to the new NTP position.
        if (!hasWifiFeature() && !hasHotspotFeature()) {
            if (requestedIndex === 3) return myNetworkModel.length - 1
            return 0
        }

        if (requestedIndex < 0) return 0
        if (requestedIndex >= myNetworkModel.length) return myNetworkModel.length - 1
        return requestedIndex
    }

    // ============================================================
    // NTP UI SIZE CONFIG
    // ปรับขนาดช่อง NTP ได้จากตรงนี้จุดเดียว
    // ntpCardHeight      = ความสูงกรอบ NTP Server 1-4
    // ntpSpinWidth       = ความกว้างของช่องเลขแต่ละชุด เช่น 192 . 168 . 1 . 1
    // ntpSpinHeight      = ความสูงของช่องเลข
    // ntpSpinFontSize    = ขนาดตัวเลขใน SpinBox
    // ntpLabelFontSize   = ขนาดข้อความ "NTP Server x"
    // ntpCardSpacing     = ระยะห่างระหว่างกล่อง NTP ซ้าย/ขวา และ บน/ล่าง
    // ntpInnerSpacing    = ระยะห่างระหว่าง SpinBox แต่ละช่อง
    // ntpCardRadius      = ความโค้งของกรอบ
    //
    // ถ้าต้องการใหญ่ขึ้นอีก:
    // - เพิ่ม ntpSpinWidth เช่น 72 -> 78
    // - เพิ่ม ntpSpinHeight เช่น 58 -> 62
    // - เพิ่ม ntpCardHeight เช่น 74 -> 82
    // ============================================================
    property int ntpCardHeight: 74
    property int ntpSpinWidth: 72
    property int ntpSpinHeight: 58
    property int ntpSpinFontSize: 22
    property int ntpLabelFontSize: 15
    property int ntpCardSpacing: 14
    property int ntpInnerSpacing: 8
    property int ntpCardRadius: 7

    // ============================================================
    // TIMEZONE UI CONFIG
    // ใช้ locationModel จาก main.qml ผ่าน appWindow.locationModelRef
    // ปรับขนาด dropdown timezone ได้จากตรงนี้
    // ============================================================
    property int timezoneCardHeight: 50
    property int timezoneLabelWidth: 115
    property int timezoneComboHeight: 42
    property int timezoneFontSize: 17
    property string selectedTimeZone: ""

    Material.theme: Material.Dark
    Material.accent: "#E91E63"

    function ip4String(a, b, c, d) {
        return a.toFixed(0).toString() + "." +
               b.toFixed(0).toString() + "." +
               c.toFixed(0).toString() + "." +
               d.toFixed(0).toString()
    }

    function locationModelObject() {
        // วิธีหลัก: main.qml ส่ง appWindow เข้ามา แล้วอ่าน appWindow.locationModelRef
        if (appWindow && appWindow.locationModelRef) {
            return appWindow.locationModelRef
        }

        // fallback: กรณี component ถูกสร้างใน context เดิมที่มองเห็น id locationModel
        try {
            return locationModel
        } catch (error) {
            return null
        }
    }

    function locationCount() {
        var m = locationModelObject()
        return m ? m.count : 0
    }

    function locationNameAt(row) {
        var m = locationModelObject()
        if (!m || row < 0 || row >= m.count) {
            return ""
        }

        var item = m.get(row)
        return item.name !== undefined ? item.name : item.value
    }

    function locationValueAt(row) {
        var m = locationModelObject()
        if (!m || row < 0 || row >= m.count) {
            return ""
        }

        var item = m.get(row)
        return item.value !== undefined ? item.value : item.name
    }

    function findLocationIndexByValue(value) {
        var m = locationModelObject()
        if (!m || value === undefined || value === null || value === "") {
            return -1
        }

        for (var i = 0; i < m.count; i++) {
            var item = m.get(i)
            if (item.value === value || item.name === value) {
                return i
            }
        }

        return -1
    }

    function validTimeZoneValue(value) {
        if (value === undefined || value === null || value === "" || value === "Select location") {
            return ""
        }
        return value
    }

    function syncSelectedTimeZone(value) {
        selectedTimeZone = validTimeZoneValue(value)

        var idx = findLocationIndexByValue(selectedTimeZone)

        if (idx >= 0 && timezoneComboBox) {
            timezoneComboBox.currentIndex = idx
        } else {
            // ไม่บังคับเป็น Asia/Bangkok
            // ถ้าไม่มีค่า ให้แสดง index 0 เช่น Select location
            if (timezoneComboBox && locationCount() > 0) {
                timezoneComboBox.currentIndex = 0
            }
        }
    }

    function selectedTimeZoneValue() {
        if (timezoneComboBox && timezoneComboBox.currentIndex >= 0) {
            return validTimeZoneValue(locationValueAt(timezoneComboBox.currentIndex))
        }
        return validTimeZoneValue(selectedTimeZone)
    }

    function ntpJsonPayload() {
        var ntp1 = ip4String(ntp1Address1.value, ntp1Address2.value, ntp1Address3.value, ntp1Address4.value)
        var ntp2 = ip4String(ntp2Address1.value, ntp2Address2.value, ntp2Address3.value, ntp2Address4.value)
        var ntp3 = ip4String(ntp3Address1.value, ntp3Address2.value, ntp3Address3.value, ntp3Address4.value)
        var ntp4 = ip4String(ntp4Address1.value, ntp4Address2.value, ntp4Address3.value, ntp4Address4.value)

        var msg = JSON.stringify({
                                     menuID: "updateNTPServer",
                                     ntpServer: ntp1 + " " + ntp2 + " " + ntp3 + " " + ntp4
                                 })

        console.log("ntpJsonPayload()",msg, " then return msg")
        return msg
    }

    function locationJsonPayload() {
        var loc = selectedTimeZoneValue()

        if (loc === undefined || loc === null || loc === "" || loc === "Select location") {
            console.warn("locationJsonPayload: empty location, skip send")
            return ""
        }

        return JSON.stringify({
            menuID: "setLocation",
            location: loc
        })
    }

    // Connections {
    //     target: appWindow
    //     function onCurrentTimeZoneChanged() {
    //         if (appWindow) {
    //             syncSelectedTimeZone(appWindow.currentTimeZone)
    //         }
    //     }
    //     function onCurrentNTPServerChanged() {
    //         if (appWindow) {
    //             syncNTPServer(appWindow.currentNTPServer)
    //         }
    //     }
    // }

    Connections {
        target: appWindow

        function onSetLocation(location) {
            console.log("NetworkEdit onSetLocation:", location)
            syncSelectedTimeZone(location)
        }

        function onUpdateNTPServer(ntpServer) {
            console.log("NetworkEdit onUpdateNTPServer:", ntpServer)
            syncNTPServer(ntpServer)
        }
    }


    function parseIpParts(ip) {
        var p = String(ip).split(".")

        return [
            p.length > 0 ? parseInt(p[0]) || 0 : 0,
            p.length > 1 ? parseInt(p[1]) || 0 : 0,
            p.length > 2 ? parseInt(p[2]) || 0 : 0,
            p.length > 3 ? parseInt(p[3]) || 0 : 0
        ]
    }

    function setNtpSpinBox(ip, box1, box2, box3, box4) {
        var p = parseIpParts(ip)

        box1.value = p[0]
        box2.value = p[1]
        box3.value = p[2]
        box4.value = p[3]
    }

    function syncNTPServer(ntpServer) {
        if (ntpServer === undefined || ntpServer === null || ntpServer === "") {
            return
        }

        var list = String(ntpServer).trim().split(/\s+/)

        if (list.length > 0){
            setNtpSpinBox(list[0], ntp1Address1, ntp1Address2, ntp1Address3, ntp1Address4)
            setNtpSpinBox("0.0.0.0", ntp2Address1, ntp2Address2, ntp2Address3, ntp2Address4)
            setNtpSpinBox("0.0.0.0", ntp3Address1, ntp3Address2, ntp3Address3, ntp3Address4)
            setNtpSpinBox("0.0.0.0", ntp4Address1, ntp4Address2, ntp4Address3, ntp4Address4)
        }

        if (list.length > 1){
            setNtpSpinBox(list[1], ntp2Address1, ntp2Address2, ntp2Address3, ntp2Address4)
            setNtpSpinBox("0.0.0.0", ntp3Address1, ntp3Address2, ntp3Address3, ntp3Address4)
            setNtpSpinBox("0.0.0.0", ntp4Address1, ntp4Address2, ntp4Address3, ntp4Address4)
        }

        if (list.length > 2){
            setNtpSpinBox(list[2], ntp3Address1, ntp3Address2, ntp3Address3, ntp3Address4)
            setNtpSpinBox("0.0.0.0", ntp4Address1, ntp4Address2, ntp4Address3, ntp4Address4)
        }

        if (list.length > 3)
            setNtpSpinBox(list[3], ntp4Address1, ntp4Address2, ntp4Address3, ntp4Address4)
    }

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
                    Layout.fillHeight: false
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
                        Layout.fillHeight: true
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
                                    currentIndex: normalizedNetworkIndex(myNetworkIndex)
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

                                        if(selectedNetworkKey() === "eth0"){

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
                                        else if(selectedNetworkKey() === "wlan0"){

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
                                        else if(selectedNetworkKey() === "hotspot"){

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
                                        else if(selectedNetworkKey() === "ntp"){
                                            console.log("onCurrentIndexChanged currentIndex == 3")
                                            label4.text = "NTP"
                                            interfaceName = "NTP"
                                            eth0DHCP.checked = false
                                            eth0EditLocalAddressConf = false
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
                                    visible: !isNtp
                                    enabled: !isNtp && eth0EditLocalAddressConf
                                    checked: eth0dhcpMethod
                                    Layout.preferredWidth: 100
                                    Layout.preferredHeight: 60
                                    Layout.fillWidth: true
                                }

                                Rectangle {
                                    visible: isNtp
                                    color: "#00000000"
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

                                        if(interfaceName === "NTP"){
                                            var setNtpAddress = ntpJsonPayload()
                                            var setLocationAddress = locationJsonPayload()

                                            console.log("setNtpAddress::", setNtpAddress)
                                            qmlCommand(setNtpAddress)

                                            if (setLocationAddress !== "") {
                                                console.log("setLocationAddress::", setLocationAddress)
                                                qmlCommand(setLocationAddress)
                                            }
                                        }
                                        else if(interfaceName === "Hotspot"){
                                            var strIpAddress = ip4String(eth0IPAddress0.value, eth0IPAddress1.value, eth0IPAddress2.value, eth0IPAddress3.value)
                                            var strSubnet    = ip4String(eth0Subnetmask0.value, eth0Subnetmask1.value, eth0Subnetmask2.value, eth0Subnetmask3.value)
                                            var strGateway   = ip4String(eth0Gateway0.value, eth0Gateway1.value, eth0Gateway2.value, eth0Gateway3.value)
                                            var strPriDNS    = ip4String(eth0PriDNS0.value, eth0PriDNS1.value, eth0PriDNS2.value, eth0PriDNS3.value)
                                            var strSecDNS    = ip4String(eth0SecDNS0.value, eth0SecDNS1.value, eth0SecDNS2.value, eth0SecDNS3.value)
                                            var ssid = hotspotSsid
                                            var password = hotspotPass
                                            setLocalAddress = '{"menuID":"updateLocalNetworkHotspot","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "ssid":"'+ ssid +'", "password":"'+ password +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        else if(interfaceName === "wlan0"){
                                            var strIpAddress = ip4String(eth0IPAddress0.value, eth0IPAddress1.value, eth0IPAddress2.value, eth0IPAddress3.value)
                                            var strSubnet    = ip4String(eth0Subnetmask0.value, eth0Subnetmask1.value, eth0Subnetmask2.value, eth0Subnetmask3.value)
                                            var strGateway   = ip4String(eth0Gateway0.value, eth0Gateway1.value, eth0Gateway2.value, eth0Gateway3.value)
                                            var strPriDNS    = ip4String(eth0PriDNS0.value, eth0PriDNS1.value, eth0PriDNS2.value, eth0PriDNS3.value)
                                            var strSecDNS    = ip4String(eth0SecDNS0.value, eth0SecDNS1.value, eth0SecDNS2.value, eth0SecDNS3.value)
                                            setLocalAddress = '{"menuID":"updateLocalNetworkWifi","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        else{
                                            var strIpAddress = ip4String(eth0IPAddress0.value, eth0IPAddress1.value, eth0IPAddress2.value, eth0IPAddress3.value)
                                            var strSubnet    = ip4String(eth0Subnetmask0.value, eth0Subnetmask1.value, eth0Subnetmask2.value, eth0Subnetmask3.value)
                                            var strGateway   = ip4String(eth0Gateway0.value, eth0Gateway1.value, eth0Gateway2.value, eth0Gateway3.value)
                                            var strPriDNS    = ip4String(eth0PriDNS0.value, eth0PriDNS1.value, eth0PriDNS2.value, eth0PriDNS3.value)
                                            var strSecDNS    = ip4String(eth0SecDNS0.value, eth0SecDNS1.value, eth0SecDNS2.value, eth0SecDNS3.value)
                                            setLocalAddress = '{"menuID":"updateLocalNetwork","dhcpmethod":"'+ eth0DHCP.checked +'", "ipaddress":"'+ strIpAddress +'", "subnet":"'+ strSubnet +'", "gateway":"'+ strGateway +'", "pridns":"'+ strPriDNS +'", "secdns":"'+ strSecDNS +'", "phyNetworkName":"'+ interfaceName +'"}'
                                            console.log("setLocalAddress::",setLocalAddress)
                                            qmlCommand(setLocalAddress)
                                        }
                                        eth0EditLocalAddressConf = false
                                        stackView.pop()
                                        listView.currentIndex = -1
                                        if (!isNtp)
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
                                visible: !isNtp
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

                            RowLayout {
                                visible: isNtp
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                anchors.leftMargin: 76
                                anchors.rightMargin: 177
                                anchors.topMargin: 10
                                anchors.bottomMargin: 10
                                spacing: ntpCardSpacing

                                ColumnLayout {
                                    spacing: ntpCardSpacing
                                    Layout.fillWidth: true
                                    Layout.alignment: Qt.AlignRight | Qt.AlignVCenter

                                    Rectangle {
                                        id: timezoneCard
                                        color: "#19000000"
                                        border.color: eth0EditLocalAddressConf ? "#66ffffff" : "#33ffffff"
                                        border.width: 1
                                        radius: ntpCardRadius
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: timezoneCardHeight

                                        RowLayout {
                                            anchors.fill: parent
                                            anchors.leftMargin: 12
                                            anchors.rightMargin: 12
                                            spacing: 12

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("Time Zone")
                                                font.family: uiFamily
                                                font.pixelSize: timezoneFontSize
                                                verticalAlignment: Text.AlignVCenter
                                                Layout.preferredWidth: timezoneLabelWidth
                                                Layout.fillHeight: true
                                            }

                                            ComboBox {
                                                id: timezoneComboBox
                                                enabled: eth0EditLocalAddressConf
                                                model: settingItem.locationModelObject()
                                                textRole: "name"
                                                font.family: uiFamily
                                                font.pixelSize: timezoneFontSize
                                                Layout.fillWidth: true
                                                Layout.preferredHeight: timezoneComboHeight

                                                contentItem: Text {
                                                    text: timezoneComboBox.currentIndex >= 0 ? settingItem.locationNameAt(timezoneComboBox.currentIndex) : selectedTimeZone
                                                    color: timezoneComboBox.enabled ? "#ffffff" : "#88ffffff"
                                                    font.family: uiFamily
                                                    font.pixelSize: timezoneFontSize
                                                    verticalAlignment: Text.AlignVCenter
                                                    elide: Text.ElideRight
                                                    leftPadding: 10
                                                    rightPadding: 26
                                                }

                                                background: Rectangle {
                                                    color: timezoneComboBox.enabled ? "#b326282b" : "#6626282b"
                                                    radius: 6
                                                    border.color: timezoneComboBox.enabled ? "#55ffffff" : "#22ffffff"
                                                    border.width: 1
                                                }

                                                delegate: ItemDelegate {
                                                    id: timezoneRow
                                                    width: ListView.view ? ListView.view.width : parent.width
                                                    height: 38
                                                    highlighted: (index === timezoneComboBox.currentIndex)

                                                    background: Rectangle {
                                                        anchors.fill: parent
                                                        color: timezoneRow.down ? "#FF262626"
                                                                             : timezoneRow.hovered ? "#CC262626"
                                                                                                   : (timezoneRow.highlighted ? "#55333333" : "#99262626")
                                                    }

                                                    contentItem: Text {
                                                        text: settingItem.locationNameAt(index)
                                                        color: timezoneRow.highlighted ? "#FFFFFF" : "#B0B0B0"
                                                        font.family: uiFamily
                                                        font.pixelSize: 15
                                                        verticalAlignment: Text.AlignVCenter
                                                        elide: Text.ElideRight
                                                        leftPadding: 10
                                                    }

                                                    onClicked: {
                                                        timezoneComboBox.currentIndex = index
                                                        selectedTimeZone = settingItem.validTimeZoneValue(settingItem.locationValueAt(index))
                                                        timezonePopup.close()
                                                    }
                                                }

                                                popup: Popup {
                                                    id: timezonePopup
                                                    y: timezoneComboBox.height
                                                    width: timezoneComboBox.width
                                                    padding: 0
                                                    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent

                                                    background: Rectangle {
                                                        color: "#FF1E1E1E"
                                                        radius: 6
                                                        border.color: "#40FFFFFF"
                                                        border.width: 1
                                                    }

                                                    contentItem: ListView {
                                                        id: timezoneListView
                                                        model: timezoneComboBox.model
                                                        currentIndex: timezoneComboBox.currentIndex
                                                        delegate: timezoneComboBox.delegate
                                                        clip: true
                                                        implicitHeight: Math.min(260, contentHeight)
                                                        boundsBehavior: Flickable.StopAtBounds

                                                        ScrollBar.vertical: ScrollBar {
                                                            policy: ScrollBar.AlwaysOn
                                                        }
                                                    }
                                                }

                                                onCurrentIndexChanged: {
                                                    if (currentIndex >= 0) {
                                                        selectedTimeZone = settingItem.validTimeZoneValue(settingItem.locationValueAt(currentIndex))
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    RowLayout {
                                        spacing: ntpCardSpacing

                                        Rectangle {
                                            color: "#19000000"
                                            border.color: eth0EditLocalAddressConf ? "#66ffffff" : "#33ffffff"
                                            border.width: 1
                                            radius: ntpCardRadius
                                            Layout.fillWidth: true
                                            Layout.preferredHeight: ntpCardHeight

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("NTP Server 1")
                                                font.family: uiFamily
                                                font.pixelSize: ntpLabelFontSize
                                                anchors.left: parent.left
                                                anchors.top: parent.top
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 5
                                                z: 1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.rightMargin: 10
                                                anchors.topMargin: 18
                                                anchors.bottomMargin: 4
                                                spacing: ntpInnerSpacing

                                                SpinBox {
                                                    id: ntp1Address1
                                                    value: ntpServer1_0
                                                    font.pixelSize: ntpSpinFontSize
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    editable: true
                                                    Layout.preferredWidth: ntpSpinWidth
                                                    Layout.preferredHeight: ntpSpinHeight
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                    enabled: eth0EditLocalAddressConf
                                                }

                                                SpinBox {
                                                    id: ntp1Address2
                                                    value: ntpServer1_1
                                                    font.pixelSize: ntpSpinFontSize
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    editable: true
                                                    Layout.preferredWidth: ntpSpinWidth
                                                    Layout.preferredHeight: ntpSpinHeight
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                    enabled: eth0EditLocalAddressConf
                                                }

                                                SpinBox {
                                                    id: ntp1Address3
                                                    value: ntpServer1_2
                                                    font.pixelSize: ntpSpinFontSize
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    editable: true
                                                    Layout.preferredWidth: ntpSpinWidth
                                                    Layout.preferredHeight: ntpSpinHeight
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                    enabled: eth0EditLocalAddressConf
                                                }

                                                SpinBox {
                                                    id: ntp1Address4
                                                    value: ntpServer1_3
                                                    font.pixelSize: ntpSpinFontSize
                                                    font.family: uiFamily
                                                    up.indicator.width: 0
                                                    up.indicator.visible: false
                                                    down.indicator.width: 0
                                                    down.indicator.visible: false
                                                    editable: true
                                                    Layout.preferredWidth: ntpSpinWidth
                                                    Layout.preferredHeight: ntpSpinHeight
                                                    Layout.fillWidth: false
                                                    to: 255
                                                    from: 0
                                                    enabled: eth0EditLocalAddressConf
                                                }
                                            }
                                        }

                                        Rectangle {
                                            color: "#19000000"
                                            border.color: eth0EditLocalAddressConf ? "#66ffffff" : "#33ffffff"
                                            border.width: 1
                                            radius: ntpCardRadius
                                            Layout.fillWidth: true
                                            Layout.preferredHeight: ntpCardHeight

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("NTP Server 2")
                                                font.family: uiFamily
                                                font.pixelSize: ntpLabelFontSize
                                                anchors.left: parent.left
                                                anchors.top: parent.top
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 5
                                                z: 1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.rightMargin: 10
                                                anchors.topMargin: 18
                                                anchors.bottomMargin: 4
                                                spacing: ntpInnerSpacing

                                                SpinBox { id: ntp2Address1; value: ntpServer2_0; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp2Address2; value: ntpServer2_1; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp2Address3; value: ntpServer2_2; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp2Address4; value: ntpServer2_3; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                            }
                                        }
                                    }

                                    RowLayout {
                                        spacing: ntpCardSpacing

                                        Rectangle {
                                            color: "#19000000"
                                            border.color: eth0EditLocalAddressConf ? "#66ffffff" : "#33ffffff"
                                            border.width: 1
                                            radius: ntpCardRadius
                                            Layout.fillWidth: true
                                            Layout.preferredHeight: ntpCardHeight

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("NTP Server 3")
                                                font.family: uiFamily
                                                font.pixelSize: ntpLabelFontSize
                                                anchors.left: parent.left
                                                anchors.top: parent.top
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 5
                                                z: 1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.rightMargin: 10
                                                anchors.topMargin: 18
                                                anchors.bottomMargin: 4
                                                spacing: ntpInnerSpacing

                                                SpinBox { id: ntp3Address1; value: ntpServer3_0; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp3Address2; value: ntpServer3_1; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp3Address3; value: ntpServer3_2; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp3Address4; value: ntpServer3_3; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                            }
                                        }

                                        Rectangle {
                                            color: "#19000000"
                                            border.color: eth0EditLocalAddressConf ? "#66ffffff" : "#33ffffff"
                                            border.width: 1
                                            radius: ntpCardRadius
                                            Layout.fillWidth: true
                                            Layout.preferredHeight: ntpCardHeight

                                            Label {
                                                color: "#a5ffffff"
                                                text: qsTr("NTP Server 4")
                                                font.family: uiFamily
                                                font.pixelSize: ntpLabelFontSize
                                                anchors.left: parent.left
                                                anchors.top: parent.top
                                                anchors.leftMargin: 10
                                                anchors.topMargin: 5
                                                z: 1
                                            }

                                            RowLayout {
                                                anchors.fill: parent
                                                anchors.leftMargin: 10
                                                anchors.rightMargin: 10
                                                anchors.topMargin: 18
                                                anchors.bottomMargin: 4
                                                spacing: ntpInnerSpacing

                                                SpinBox { id: ntp4Address1; value: ntpServer4_0; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp4Address2; value: ntpServer4_1; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp4Address3; value: ntpServer4_2; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                                SpinBox { id: ntp4Address4; value: ntpServer4_3; font.pixelSize: ntpSpinFontSize; font.family: uiFamily; up.indicator.width: 0; up.indicator.visible: false; down.indicator.width: 0; down.indicator.visible: false; editable: true; Layout.preferredWidth: ntpSpinWidth; Layout.preferredHeight: ntpSpinHeight; Layout.fillWidth: false; to: 255; from: 0; enabled: eth0EditLocalAddressConf }
                                            }
                                        }
                                    }
                                }

                                clip: true
                            }
                            Layout.preferredWidth: 1024
                            Layout.preferredHeight: 250
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignLeft | Qt.AlignTop
                        }

                        Item {
                            visible: false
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

        myNetworkModel = buildNetworkModel()
        comboBox.currentIndex = normalizedNetworkIndex(myNetworkIndex)

        console.log("NetworkEdit Component.onCompleted")
        console.log("NetworkEdit appWindow =", appWindow)

        if (appWindow) {
            console.log("NetworkEdit appWindow OK")
            console.log("NetworkEdit currentTimeZone =", appWindow.currentTimeZone)
            console.log("NetworkEdit currentNTPServer =", appWindow.currentNTPServer)

            if (appWindow.currentTimeZone !== undefined &&
                appWindow.currentTimeZone !== null &&
                appWindow.currentTimeZone !== "" &&
                appWindow.currentTimeZone !== "Select location") {

                syncSelectedTimeZone(appWindow.currentTimeZone)
            }

            syncNTPServer(appWindow.currentNTPServer)
        } else {
            console.warn("NetworkEdit appWindow is NULL")
        }

        qmlCommand("{\"menuID\":\"getSystemPage\"}")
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

    Timer {
        id: signalTestTimer
        interval: 1000
        running: false
        repeat: false

        onTriggered: {
            if (appWindow) {
                console.log("NetworkEdit test emit from appWindow")
                // appWindow.setLocation("Asia/Bangkok")
                // appWindow.updateNTPServer("192.168.10.95 192.168.10.96 192.168.10.97 192.168.10.98")
                var setNtpAddress = ntpJsonPayload()
                var setLocationAddress = locationJsonPayload()

                console.log("setNtpAddress::", setNtpAddress)
                qmlCommand(setNtpAddress)

                console.log("setLocationAddress::", setLocationAddress)
                qmlCommand(setLocationAddress)
            } else {
                console.warn("NetworkEdit test failed: appWindow is NULL")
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
    D{i:0;autoSize:true;height:800;width:1024}D{i:108}
}
##^##*/
