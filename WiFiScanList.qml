import QtQuick 2.12
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.0
import QtGraphicalEffects 1.0

Item {
    id: itemCallInOut
    visible: true
    width: 1024 //515
    height: 560 //432

    Material.theme: Material.Dark
    Material.accent: colorPink
    property bool wifiOn: curWifiOn
    property bool hotspotOn: curHotspotOn

    // onWifiOnChanged: {
    //     swch.checked = wifiOn
    // }

    // onHotspotOnChanged: {
    //     hotspot.checked = hotspotOn
    // }
    onVisibleChanged: {
        if (!visible && hotspotPopup.visible)
            hotspotPopup.close()
    }

    Component.onCompleted: {
        if (curHotspotOn) {
            hotspotPopup.open()
        }
        if (curWifiOn) {
            hotspotPopup.close()
        }
    }

    Popup {
        id: hotspotPopup
        width: 380
        height: 140
        modal: false
        focus: true
        dim: false
        closePolicy: Popup.NoAutoClose
        x: (parent.width - width) / 2
        y: 100
        opacity: 0.95
        font.family: uiFamily

        background: Rectangle {
            anchors.fill: parent
            radius: 16
            border.color: "#FF4081"
            border.width: 2
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#44000000" }
                GradientStop { position: 1.0; color: "#88000000" }
            }
            layer.enabled: true
            layer.effect: DropShadow {
                color: "#80000000"
                radius: 12
                samples: 15
                horizontalOffset: 0
                verticalOffset: 6
            }
        }

        contentItem: RowLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 16

            Item {
                width: Math.min(parent.height, 60)
                height: width
                Layout.alignment: Qt.AlignVCenter

                Image {
                    id: hotspotIcon
                    anchors.centerIn: parent
                    source: "qrc:/png/hotspot.png"
                    fillMode: Image.PreserveAspectFit
                    anchors.fill: parent
                    sourceSize.width: 60
                    sourceSize.height: 60
                    smooth: true
                }
            }


            ColumnLayout {
                spacing: 4
                Layout.fillWidth: true

                Text {
                    font.family: uiFamily
                    text: "Hotspot is now active"
                    color: "#ffffff"
                    font.bold: true
                    font.pixelSize: 20
                    horizontalAlignment: Text.AlignLeft
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                Text {
                    font.family: uiFamily
                    text: "Devices can now connect to this hotspot."
                    color: "#dddddd"
                    font.pixelSize: 14
                    horizontalAlignment: Text.AlignLeft
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }
            }
        }
    }



    Rectangle {
        id: gridBg
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: 50
        color: "#79262626"     // พื้นหลังตามต้องการ
        radius: 0              // เอาออกได้ถ้าไม่ต้องการมุมโค้ง

        GridView {
            id: gridView
            anchors.fill: parent
            clip: true
            flow: GridView.FlowLeftToRight
            flickableDirection: Flickable.VerticalFlick
            snapMode: GridView.NoSnap

            // ใช้ขนาดอิงจากตัวเองได้เหมือนเดิม
            contentHeight: height/4
            contentWidth:  width
            cellHeight:    height/4
            cellWidth:     width

            delegate: Item {
                WiFiCard {
                    font.family: uiFamily
                    width:  gridView.width
                    height: gridView.height/4
                    ssid:           list_ESSID
                    signalLevel:    list_Signallevel
                    encryptionkey:  list_Encryptionkey
                    connectstatus:  list_connected
                    password:       list_password
                    // ถ้า WiFiCard มีสีพื้นหลัง ให้ทำโปร่งเพื่อเห็นพื้นหลังด้านหลัง
                    // color: "transparent"
                }
            }
            model: wifiScanList
        }
    }


    RowLayout {
        id: rowLayout
        y: 0
        anchors.right: parent.right

        // ---------- HOTSPOT (ส้ม) ----------
        Switch {
            id: hotspot
            text: qsTr("Hotspot")
            checked: curHotspotOn
            font.family: uiFamily
            Layout.preferredWidth: 200
            Layout.preferredHeight: 50
            hoverEnabled: true

            // padding เพื่อเว้นที่ให้ indicator แบบ custom
            leftPadding: 76
            rightPadding: 12

            // สีหลักของสวิตช์นี้
            readonly property color onColor:  "#2979FF"   // ส้มสด
            readonly property color offTrack: "#404040"   // เทาเข้ม (แทร็กตอนปิด)
            readonly property color offKnob:  "#BDBDBD"   // เทาปุ่มตอนปิด

            // ใส่ MouseArea แค่เพื่อเปลี่ยน cursor ไม่ให้กินคลิก
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.NoButton   // สำคัญ: ไม่ดักคลิก
                cursorShape: Qt.PointingHandCursor
            }

            // ปุ่ม/แทร็ก (indicator) แบบ custom
            indicator: Rectangle {
                // ตำแหน่ง + ขนาดของแทร็ก
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: 60; height: 32; radius: height/2
                color: hotspot.checked ? hotspot.onColor : hotspot.offTrack
                border.color: hotspot.checked ? hotspot.onColor : "#606060"
                antialiasing: true

                // ปุ่มกลม (knob)
                Rectangle {
                    id: knob1
                    width: 28; height: 28; radius: height/2
                    anchors.verticalCenter: parent.verticalCenter
                    x: hotspot.checked ? parent.width - width - 2 : 2
                    color: "#FFFFFF"
                    border.color: hotspot.checked ? "#FFFFFF" : hotspot.offKnob
                    antialiasing: true
                    Behavior on x { NumberAnimation { duration: 140; easing.type: Easing.InOutQuad } }
                    // เงาเบา ๆ ให้เด่น
                    layer.enabled: true
                    layer.samples: 8
                }
            }

            // ข้อความ (ให้สีตามสถานะ)
            contentItem: Text {
                text: hotspot.text
                color: hotspot.checked ? hotspot.onColor : "#E0E0E0"
                font.pointSize: 20
                // font.family: "Times New Roman"
                font.family: uiFamily
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                if (curHotspotOn){
                    qmlCommand('{\"menuID\":\"offHotspot\"}')
                    hotspotPopup.close()
                } else {
                    qmlCommand('{\"menuID\":\"onHotspot\"}')
                    hotspotPopup.open()
                }
                wifiOn = false
                curHotspotOn = !curHotspotOn
                console.log(hotspot.checked ? "{\"menuID\":\"onHotspot\"}" : "{\"menuID\":\"offHotspot\"}", curHotspotOn)
            }
        }

        // ---------- WI-FI (น้ำเงิน) ----------
        Switch {
            id: swch
            text: qsTr("Wi-Fi")
            checked: wifiOn
            font.family: uiFamily
            Layout.preferredWidth: 144
            Layout.preferredHeight: 50
            hoverEnabled: true


            leftPadding: 76
            rightPadding: 12

            readonly property color onColor:  "#2979FF"   // น้ำเงินเด่น
            readonly property color offTrack: "#404040"
            readonly property color offKnob:  "#BDBDBD"

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.NoButton
                cursorShape: Qt.PointingHandCursor
            }

            indicator: Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                width: 60; height: 32; radius: height/2
                color: swch.checked ? swch.onColor : swch.offTrack
                border.color: swch.checked ? swch.onColor : "#606060"
                antialiasing: true

                Rectangle {
                    id: knob2
                    width: 28; height: 28; radius: height/2
                    anchors.verticalCenter: parent.verticalCenter
                    x: swch.checked ? parent.width - width - 2 : 2
                    color: "#FFFFFF"
                    border.color: swch.checked ? "#FFFFFF" : swch.offKnob
                    antialiasing: true
                    Behavior on x { NumberAnimation { duration: 140; easing.type: Easing.InOutQuad } }
                    layer.enabled: true
                    layer.samples: 8
                }
            }

            contentItem: Text {
                text: swch.text
                color: swch.checked ? swch.onColor : "#E0E0E0"
                font.pointSize: 20
                // font.family: "Times New Roman"
                font.family: uiFamily
                verticalAlignment: Text.AlignVCenter
            }

            onClicked: {
                console.log("{OnClick::", wifiOn)
                if (wifiOn){
                    qmlCommand('{\"menuID\":\"offwifi\"}')
                    console.log("{\"menuID\":\"offwifi\"}", wifiOn)
                } else {
                    qmlCommand('{\"menuID\":\"onwifi\"}')
                    console.log("{\"menuID\":\"onwifi\"}", wifiOn)
                }
                curHotspotOn = false
                wifiOn = !wifiOn
            }
        }
    }

}
