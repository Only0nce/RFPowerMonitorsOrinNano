import QtQuick 2.0

Item {
    // === เลือกฟอนต์และน้ำหนักที่ต้องการที่นี่ ===
    // property string uiFamily: k2d.name         // "Kanit", "IBM Plex Sans Thai", "K2D", "Prompt"
    property int    uiWeight: Font.DemiBold          // Font.Light/Normal/Medium/DemiBold/Bold/Black

    property real row: 2
    property real column: 3

    GridView {
        id: gridView
        anchors.fill: parent
        clip: true
        flow: GridView.FlowLeftToRight
        contentHeight: (height/row)
        contentWidth: (width/column)
        cellHeight: height/row
        cellWidth: width/column

        delegate: Item {
            id: itemMonitor
            width: gridView.cellWidth
            height: gridView.cellHeight

            property color normalColor:  "#666666"
            property color pressedColor: "#FFFFFF"
            property color normalBorder: "#FFFFFF"
            property color pressedBorder:"#4d4d4d"

            Rectangle {
                id: card
                anchors.centerIn: parent
                width:  gridView.cellWidth  * 0.95
                height: gridView.cellHeight * 0.95
                radius: Math.min(width, height) * 0.06
                color:       mouse.pressed ? pressedColor  : normalColor
                border.color:mouse.pressed ? pressedBorder : normalBorder
                border.width: Math.max(2, Math.min(width, height) * 0.012)
                Behavior on color        { ColorAnimation { duration: 100 } }
                Behavior on border.color { ColorAnimation { duration: 100 } }
            }

            Text {
                id: titleText
                anchors.fill: card
                anchors.margins: Math.min(card.width, card.height) * 0.08
                text: name
                color: mouse.pressed ? "#0d0d0d" : "#FFFFFF"
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                // ==== เปลี่ยนฟอนต์ที่นี่ ====
                font.family: uiFamily
                font.weight: uiWeight    // แทนการใช้ font.bold
                // font.bold: true       // ไม่จำเป็นถ้าตั้ง weight แล้ว

                property real base: Math.min(card.width, card.height)
                font.pixelSize: Math.max(12, base * 0.22)
            }

            MouseArea {
                id: mouse
                anchors.fill: card
                hoverEnabled: true
                preventStealing: true
                onClicked: {
                    var t = name;
                    if      (t === "Power Sensor") { if (listView.currentIndex !== 2)  listView.currentIndex = 2; }
                    else if (t === "Site")         { if (listView.currentIndex !== 4)  listView.currentIndex = 4; }
                    else if (t === "Calibration")  { if (listView.currentIndex !== 7)  listView.currentIndex = 7; }
                    else if (t === "Network")      { if (listView.currentIndex !== 9)  listView.currentIndex = 9; }
                    else if (t === "Settings")     { if (listView.currentIndex !== 11) listView.currentIndex = 11; }
                    else if (t === "RX SNMP Info")      { if (listView.currentIndex !== 12) listView.currentIndex = 12; }
                    else if (t === "Wifi") {
                        if (featureWifi && listView.currentIndex !== 14)
                            listView.currentIndex = 14;
                    }
                }
            }
        }
        model: listMenuButton
    }
}
