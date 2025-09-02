import QtQuick 2.0

Item {
    property real row: 2
    property real column: 3
    GridView {
        id: gridView
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.bottomMargin: 0
        anchors.topMargin: 0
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

            // ปรับง่าย ๆ ตรงนี้
            property color normalColor:  "#666666"
            property color pressedColor: "#FFFFFF"   // เขียวหม่นตอนกด
            property color normalBorder: "#FFFFFF"
            property color pressedBorder:"#4d4d4d"   // กรอบเขียวตอนกด

            Rectangle {
                id: card
                anchors.centerIn: parent
                width:  gridView.cellWidth  * 0.95
                height: gridView.cellHeight * 0.95
                radius: Math.min(width, height) * 0.06

                // // ผูกกับสถานะเมาส์ -> ไม่ค้าง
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
                font.bold: true
                property real base: Math.min(card.width, card.height)
                font.pixelSize: Math.max(12, base * 0.22)
            }

            MouseArea {
                id: mouse
                anchors.fill: card
                hoverEnabled: true
                preventStealing: true   // กัน GridView ขโมย gesture
                onCanceled: {           // กรณีกดแล้วลากหลุด/โดนขโมย
                    // รีเซ็ตกลับปกติเสมอ
                    // (ไม่ต้อง set สีเอง เพราะ color ผูกกับ mouse.pressed อยู่แล้ว)
                }

                onClicked: {
                    var t = name;
                    if      (t === "Power Sensor") { if (listView.currentIndex !== 2)  listView.currentIndex = 2; }
                    else if (t === "Role")         { if (listView.currentIndex !== 4)  listView.currentIndex = 4; }
                    else if (t === "Calibration")  { if (listView.currentIndex !== 7)  listView.currentIndex = 7; }
                    else if (t === "Network")      { if (listView.currentIndex !== 9)  listView.currentIndex = 9; }
                    else if (t === "Setting")       { if (listView.currentIndex !== 11) listView.currentIndex = 11; }
                    else if (t === "Rx Info")      { if (listView.currentIndex !== 12) listView.currentIndex = 12; }
                    else if (t === "Wifi")         { if (listView.currentIndex !== 14) listView.currentIndex = 14; }
                }
            }
        }



        model: listMenuButton
    }
}
