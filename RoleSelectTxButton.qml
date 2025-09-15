import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtCharts 2.2

Item {
    id: root

    // ---------- API ----------
    property real  role_ID: 0
    property real  buttonID: 0
    property string iconName: "ID"
    property bool   setfocus: false

    // id TX ที่เลือก (จากโมเดล listTransmitter)
    property real  idSelected: 0

    // เปิด/ปิดการใช้งาน RS232 สำหรับช่องนี้
    property bool  rs232Enable: false

    // เลือก RX ตาม index (ถ้าไม่กำหนดจะ map ตาม index ของ TX/ปุ่ม)
    property int   rxIndex: -1

    // alias ที่ภายนอกใช้งาน
    property alias backButtonImage: backButtonImage
    property alias label: label
    property alias transmitterIdSelected: transmitterIdSelected

    // แจ้งภายนอกเมื่อเลือก TX ใหม่
    signal txSelected(int txId)

    width: 300
    height: 100
    property alias rs232Button: rs232Button

    // ---------- FX ----------
    DropShadow {
        visible: setfocus
        anchors.fill: card
        radius: card.radius
        samples: 9
        color: "#060606"
        horizontalOffset: 0
        verticalOffset: 0
        source: card
    }

    // ---------- Card ----------
    Rectangle {
        id: card
        anchors.fill: parent
        color: "#79262626"     // พื้นหลังตามที่ต้องการ
        radius: height * 0.05

        RowLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8

            Label {
                id: label
                color: "#ccffffff"
                text: iconName
                Layout.leftMargin: 4
                Layout.preferredWidth: 30
                font.bold: setfocus
                font.pointSize: 16
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignLeft
            }

            ToolButton {
                id: rs232Button
                Layout.preferredWidth: 90
                Layout.preferredHeight: 40
                Layout.alignment: Qt.AlignVCenter
                font.family: uiFamily
                background: Rectangle { anchors.fill: parent; color: "transparent" }
                contentItem: Rectangle {
                    anchors.fill: parent; color: "#00ffffff"
                    Image {
                        id: backButtonImage
                        anchors.fill: parent
                        anchors.leftMargin: 20
                        opacity: 0.8
                        fillMode: Image.PreserveAspectFit
                        source: "images/radioIcon.png"
                        horizontalAlignment: Image.AlignHCenter
                        verticalAlignment: Image.AlignVCenter
                    }
                    Label {
                        id: rs232
                        visible: (iconName === " 1" || iconName === " 2")
                        color: rs232Enable ? "#ffffff" : "#555555"
                        text: qsTr("RS232")
                        font.family: uiFamily
                        rotation: 270
                        anchors.left: parent.left
                        anchors.bottom: parent.bottom
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignTop
                    }
                }
            }

            // ---------- ComboBox: TX | RX ----------
            ComboBox {
                id: transmitterIdSelected
                Layout.fillWidth: true
                Layout.rightMargin: 4
                opacity: 0.8
                font.family: uiFamily

                model: listTransmitter
                textRole: ""   // จัดการข้อความเอง

                // ช่วยดึงชื่อ TX
                function txNameForIndex(i) {
                    for (var row = 0; row < listTransmitter.count; row++) {
                        var it = listTransmitter.get(row)
                        if (it.index === i) {
                            return it.nameShow || it.name || (it.index !== undefined ? ("#" + it.index) : ("TX#" + i))
                        }
                    }
                    // if (!listTransmitter || i < 0 || i >= listTransmitter.count) return ""
                    // var it = listTransmitter.get(i)
                    // return it.nameShow || it.name || (it.index !== undefined ? ("#" + it.index) : ("TX#" + i))
                }

                // ช่วยดึงชื่อ RX จาก listOidCommand (ผูกกับ oid ของ TX)
                function rxNameForIndex(i) {
                    // if (!listTransmitter || i < 0 || i >= listTransmitter.count) return "Disable"
                    var it_tx = listTransmitter.get(i)
                    for (var row = 0; row < listTransmitter.count; row++) {
                        it_tx = listTransmitter.get(row)
                        if (it_tx.index === i) {
                            if (it_tx.oid === 0) return "Disable"
                            if (!listOidCommand || listOidCommand.count === 0) return "Disable"
                            var idx = it_tx.oid
                            var it = listOidCommand.get(idx)
                            return it.nameShow || it.name || (it.index !== undefined ? ("OID#" + it.index) : ("RX#" + idx))
                        }
                    }

                    // console.log("listTransmitter: index=", it_tx.index, " it.name", it_tx.name)

                }



                // แถบแสดงผลตอนปิด popup + ไอคอนบอกเลื่อน (↕)
                contentItem: Row {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 6

                    Text {
                        text: transmitterIdSelected.txNameForIndex(transmitterIdSelected.currentIndex)
                        color: "#FFFFFF"
                        font.family: uiFamily
                        elide: Text.ElideRight
                        verticalAlignment: Text.AlignVCenter
                    }
                    Text { text: " | "; color: "#FFFFFF"; verticalAlignment: Text.AlignVCenter }
                    Text {
                        text: transmitterIdSelected.rxNameForIndex(transmitterIdSelected.currentIndex)
                        color: "#FFFFFF"
                        font.family: uiFamily
                        elide: Text.ElideRight
                        verticalAlignment: Text.AlignVCenter
                    }

                    // Item { Layout.fillWidth: true } // ดัน ↕ ไปขวา

                    // Text {
                    //     text: "\u2195"            // ↕
                    //     color: "#A0FFFFFF"         // เทาอ่อน
                    //     verticalAlignment: Text.AlignVCenter
                    // }
                }

                // delegate แสดงในรายการ (ปรับสีเข้ม)
                delegate: ItemDelegate {
                    id: row
                    font.family: uiFamily
                    width: ListView.view ? ListView.view.width : parent.width
                    highlighted: (index === transmitterIdSelected.currentIndex)

                    background: Rectangle {
                        anchors.fill: parent
                        color: row.down    ? "#FF262626"   // กด: เข้มสุด
                             : row.hovered ? "#CC262626"   // โฮเวอร์: เข้ม
                             : "#99262626"                 // ปกติ: เทาเข้มโปร่ง ~60%
                    }

                    contentItem: Row {
                        spacing: 8
                        Text { text: transmitterIdSelected.txNameForIndex(index); color: row.highlighted ? "#FFFFFF" : "#808080"; elide: Text.ElideRight;font.family: uiFamily }
                        Text { text: " | "; color: row.highlighted ? "#FFFFFF" : "#808080";font.family: uiFamily }
                        Text { text: transmitterIdSelected.rxNameForIndex(index); color: row.highlighted ? "#FFFFFF" : "#808080"; elide: Text.ElideRight;font.family: uiFamily }
                    }

                    onClicked: {
                        transmitterIdSelected.currentIndex = index
                        cbPopup.close()                   // << ปิดทันทีหลังเลือก
                    }
                }

                // ปรับ popup เองเพื่อใส่ ScrollBar + เฟด + ลูกศร
                popup: Popup {
                    id: cbPopup
                    y: transmitterIdSelected.height
                    width: transmitterIdSelected.width
                    padding: 0
                    font.family: uiFamily
                    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
                    background: Rectangle {
                        color: "#FF1E1E1E"
                        radius: 6
                        border.color: "#40FFFFFF"
                        border.width: 1
                    }

                    contentItem: ListView {
                        id: lv
                        model: transmitterIdSelected.model
                        currentIndex: transmitterIdSelected.currentIndex
                        delegate: transmitterIdSelected.delegate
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
                        color: "#CCFFFFFF"
                        font.pixelSize: 10
                        font.family: uiFamily
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.topMargin: 2
                        opacity: lv.contentY > 0 ? 0.8 : 0.0
                        Behavior on opacity { NumberAnimation { duration: 150 } }
                    }
                    // ลูกศรล่าง
                    Text {
                        text: "\u25BC"              // ▼
                        color: "#CCFFFFFF"
                        font.pixelSize: 10
                        font.family: uiFamily
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottomMargin: 2
                        opacity: lv.contentY < lv.contentHeight - lv.height - 1 ? 0.8 : 0.0
                        Behavior on opacity { NumberAnimation { duration: 150 } }
                    }
                }

                // --- sync currentIndex <-> idSelected (กัน loop) ---
                property bool _syncing: false

                function idxFromId(id) {
                    if (typeof checkCurrentTransmitterList === "function")
                        return checkCurrentTransmitterList(id)
                    if (!listTransmitter) return -1
                    for (var i = 0; i < listTransmitter.count; ++i) {
                        var it = listTransmitter.get(i)
                        if (it && it.index === id) return i
                    }
                    return -1
                }
                function idFromIdx(idx) {
                    if (!listTransmitter || idx < 0 || idx >= listTransmitter.count) return -1
                    if (typeof getTransmitterID === "function")
                        return getTransmitterID(idx)
                    var it = listTransmitter.get(idx)
                    return (it && it.index !== undefined) ? it.index : idx
                }

                function syncFromId() {
                    if (_syncing) return
                    _syncing = true
                    var idx = idxFromId(root.idSelected)
                    if (idx >= 0 && idx < (listTransmitter ? listTransmitter.count : 0))
                        currentIndex = idx
                    _syncing = false
                }

                onCurrentIndexChanged: {
                    if (_syncing) return
                    _syncing = true
                    var newId = idFromIdx(currentIndex)
                    if (newId !== -1) {
                        root.idSelected = newId
                        root.txSelected(newId)
                    }
                    _syncing = false
                }

                Component.onCompleted: syncFromId()
                onModelChanged: syncFromId()
            }

        }
    }
}
