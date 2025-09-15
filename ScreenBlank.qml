import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtQuick.Controls.Styles 1.4
import QtQuick.Controls.Material 2.1
import QtQuick.Window 2.2

Item {
    id: settingItem
    property var myModel: [ "1 Min", "2 Min", "3 Min",
        "4 Min", "5 Min", "10 Min",
        "15 Min", "20 Min", "30 Min",
        "60 Min", "Never"]

    // property alias comboBox1DisplayText: comboBox1.displayText

    // anchors.fill: parent   // << ใช้แบบนี้แทนการอ้าง Screen
    implicitWidth: 1024
    implicitHeight: 845
    Material.theme: Material.Dark
    Material.accent: "#E91E63"

    Rectangle {
        id: rectangle1
        // anchors.topMargin: 40    // เว้นด้านบน 40px
        // parent: (Window.window && Window.window.contentItem) ? Window.window.contentItem : null
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
            bottom: parent.bottom
            // topMargin: 45   // เว้นขอบบน 40px
        }
        color: "#79262626"

        // แสดงเฉพาะตอนหน้า Active บน StackView

        ColumnLayout {
            id: columnLayout1
            y: 0
            height: 51
            anchors.left: parent.left
            anchors.right: parent.right
            Text {
                color: "#f9f6f6"
                text: qsTr("Setting")
                font.family: uiFamily
                font.pixelSize: 27
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                Layout.preferredHeight: 82
                Layout.fillWidth: true
                Layout.fillHeight: true
            }

            Rectangle {
                id: rectangle
                visible: true
                color: "#00ff0a0a"
                ColumnLayout {
                    id: columnLayout
                    x: 32
                    y: 25
                    spacing: 5
                    ColumnLayout {
                        spacing: 12
                        RowLayout {
                            spacing: 10
                            Rectangle {
                                width: 6
                                height: 24
                                color: "#e91e63"
                                radius: 3
                            }

                            Text {
                                color: "#ffffff"
                                text: "Change Password"
                                font.family: uiFamily
                                font.pixelSize: 18
                                font.bold: true
                            }
                            Layout.fillWidth: true
                        }


                        TextField {
                            id: pwdOldField
                            height: 34
                            font.pixelSize: 14
                            placeholderTextColor: "#b0b0b0"
                            font.family: uiFamily
                            placeholderText: "Current password"
                            onTextChanged: { pwdHintText.text = ""; pwdHintText.color = "#9CCC65" }
                            leftPadding: 12
                            echoMode: pwdShowAllCheck.checked ? TextInput.Normal : TextInput.Password
                            background: Rectangle {
                                color: "#262626"
                                radius: 8
                                border.color: activeFocus ? "#E91E63" : "#5A5A5A"
                                border.width: 1
                            }
                            Layout.fillWidth: true
                        }


                        TextField {
                            id: pwdNewField
                            height: 34
                            font.pixelSize: 14
                            font.family: uiFamily
                            placeholderTextColor: "#b0b0b0"
                            placeholderText: "New password"
                            onTextChanged: { pwdHintText.text = ""; pwdHintText.color = "#9CCC65" }
                            leftPadding: 12
                            echoMode: pwdShowAllCheck.checked ? TextInput.Normal : TextInput.Password
                            background: Rectangle {
                                color: "#262626"
                                radius: 8
                                border.color: activeFocus ? "#E91E63" : "#5A5A5A"
                                border.width: 1
                            }
                            Layout.fillWidth: true
                        }


                        TextField {
                            id: pwdConfirmField
                            height: 34
                            font.pixelSize: 14
                            font.family: uiFamily
                            placeholderTextColor: "#b0b0b0"
                            placeholderText: "Confirm new password"
                            onTextChanged: { pwdHintText.text = ""; pwdHintText.color = "#9CCC65" }
                            leftPadding: 12
                            echoMode: pwdShowAllCheck.checked ? TextInput.Normal : TextInput.Password
                            background: Rectangle {
                                color: "#262626"
                                radius: 8
                                border.color: activeFocus ? "#E91E63" : "#5A5A5A"
                                border.width: 1
                            }
                            Layout.fillWidth: true
                        }


                        Text {
                            id: pwdHintText
                            visible: text.length > 0
                            color: "#9ccc65"
                            font.family: uiFamily
                            text: ""
                            font.pixelSize: 12
                            Layout.fillWidth: true
                        }


                        RowLayout {
                            spacing: 10
                            CheckBox {
                                id: pwdShowAllCheck
                                indicator: null
                                font.family: uiFamily
                                contentItem: RowLayout {
                                    spacing: 6
                                    Rectangle {
                                        color: pwdShowAllCheck.checked ? "#E91E63" : "transparent"
                                        radius: 4
                                        border.color: "#e0e0e0"
                                        border.width: 1
                                        implicitWidth: 18
                                        implicitHeight: 18
                                        Rectangle {
                                            width: 10
                                            height: 10
                                            color: pwdShowAllCheck.checked ? "white" : "transparent"
                                            radius: 2
                                            anchors.centerIn: parent
                                        }
                                    }

                                    Text {
                                        color: "#e0e0e0"
                                        text: pwdShowAllCheck.checked ? "Hide passwords" : "Show passwords"
                                        font.family: uiFamily
                                        font.pixelSize: 13
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                }
                                Layout.alignment: Qt.AlignLeft
                            }

                            Button {
                                id: pwdCancelBtn
                                text: "Cancel"
                                onClicked: {
                                    pwdOldField.text = ""
                                    pwdNewField.text = ""
                                    pwdConfirmField.text = ""
                                    pwdHintText.text = ""
                                    pwdHintText.color = "#9CCC65"
                                }
                                implicitWidth: 140
                                implicitHeight: 48
                                hoverEnabled: true
                                contentItem: Text {
                                    color: "#ffffff"
                                    text: parent.text
                                    font.family: uiFamily
                                    font.pixelSize: 14
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                background: Rectangle {
                                    id: cancelBg
                                    color: "#616161"
                                    radius: 8
                                }
                                states: [
                                    State {
                                        name: "hover"
                                        when: pwdCancelBtn.hovered
                                        PropertyChanges {
                                            target: cancelBg
                                            color: "#B71C1C"
                                        }
                                    }]
                            }

                            Button {
                                id: pwdSaveBtn
                                text: "Save"
                                font.family: uiFamily
                                implicitWidth: 140
                                implicitHeight: 48
                                hoverEnabled: true

                                // เปิดปุ่มเมื่อข้อมูลครบตามเงื่อนไข
                                enabled: pwdOldField.text.length > 0
                                         && pwdNewField.text.length >= 5
                                         && pwdConfirmField.text.length >= 5

                                onClicked: {
                                    if (pwdMonitor !== pwdOldField.text) {
                                        pwdHintText.text = "Old passwords do not match"
                                        pwdHintText.color = "#EF9A9A"
                                        return
                                    }
                                    if (pwdNewField.text.length < 5) {
                                        pwdHintText.text = "New password must be at least 5 characters"
                                        pwdHintText.color = "#EF9A9A"
                                        return
                                    }
                                    if (pwdNewField.text !== pwdConfirmField.text) {
                                        pwdHintText.text = "New passwords do not match"
                                        pwdHintText.color = "#EF9A9A"
                                        return
                                    }

                                    // ✅ ผ่าน validation → ส่งข้อมูล
                                    let payload = {
                                        menuID: "ChangePassword",
                                        oldPassword: pwdOldField.text,
                                        newPassword: pwdNewField.text
                                    }
                                    qmlCommand(JSON.stringify(payload))

                                    // ล้างฟอร์ม → enabled จะกลายเป็น false จาก binding เอง
                                    pwdOldField.text = ""
                                    pwdNewField.text = ""
                                    pwdConfirmField.text = ""
                                    pwdHintText.text = "Password change request sent"
                                    pwdHintText.color = "#9CCC65"
                                }

                                contentItem: Text {
                                    color: "#ffffff"
                                    text: parent.text
                                    font.family: uiFamily
                                    font.pixelSize: 14
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                    font.bold: true
                                }

                                background: Rectangle {
                                    id: saveBg
                                    radius: 8
                                    // ปกติ: เขียวถ้า enabled, เทาถ้า disabled
                                    color: pwdSaveBtn.enabled ? "#4CAF50" : "#616161"
                                    Behavior on color { ColorAnimation { duration: 120 } }
                                }

                                // สีตอน hover/pressed ทำงานเฉพาะเมื่อ enabled
                                states: [
                                    State {
                                        name: "hover"
                                        when: pwdSaveBtn.hovered && pwdSaveBtn.enabled && !pwdSaveBtn.down
                                        PropertyChanges { target: saveBg; color: "#66FF66" }   // เขียวสว่างตอน hover
                                    },
                                    State {
                                        name: "pressed"
                                        when: pwdSaveBtn.down && pwdSaveBtn.enabled
                                        PropertyChanges { target: saveBg; color: "#2E7D32" }   // เขียวเข้มตอนกด
                                    }
                                ]
                            }



                            Layout.fillWidth: true
                            Layout.bottomMargin: 8
                            Layout.alignment: Qt.AlignRight
                        }
                        Layout.topMargin: 25
                    }

                    RowLayout {
                        id: rowLayout
                        x: 0
                        y: 280
                        RowLayout {
                            id: rowLayout2
                            Rectangle {
                                width: 6
                                height: 24
                                color: "#e91e63"
                                radius: 3
                            }

                            Text {
                                width: 120
                                color: "#ffffff"
                                text: "Screen Blank"
                                font.family: uiFamily
                                font.pixelSize: 18
                                font.bold: true
                            }
                            Layout.rightMargin: 15
                            Layout.preferredWidth: 130
                            Layout.fillWidth: true
                        }

                        ComboBox {
                            id: comboBox
                            onCurrentIndexChanged: {
                                let jsonData = { menuID: "ScreenBlank", ScreenBlank: currentIndex }
                                qmlCommand(JSON.stringify(jsonData));
                            }
                            model: myModel
                            font.pointSize: 14
                            currentIndex: myCurrentIndex
                            Layout.preferredWidth: 200
                            Layout.fillHeight: false
                            font.family: uiFamily


                            function getNameInModel(i) {
                                if (!myModel || i < 0 || i >= myModel.length) return ""
                                var it = myModel[i]
                                return it
                            }

                            delegate: ItemDelegate {
                                id: row
                                width: ListView.view ? ListView.view.width : parent.width
                                highlighted: (index === comboBox.currentIndex)
                                font.family: uiFamily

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
                                        font.family: uiFamily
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
                                    font.family: uiFamily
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
                                    font.family: uiFamily
                                    font.pixelSize: 10
                                    anchors.bottom: parent.bottom
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.bottomMargin: 2
                                    opacity: lv.contentY < lv.contentHeight - lv.height - 1 ? 0.8 : 0.0
                                    Behavior on opacity { NumberAnimation { duration: 150 } }
                                }
                            }
                        }

                        Label {
                            id: label1
                            color: "#ffffff"
                            text: qsTr("Turns the screen off after a period of inactivity")
                            font.family: uiFamily
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            font.pointSize: 14
                            Layout.preferredWidth: 474
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                        }
                    }

                    RowLayout {
                        id: rowLayout1
                        x: 0
                        y: 285
                        RowLayout {
                            id: rowLayout3
                            Rectangle {
                                width: 6
                                height: 24
                                color: "#e91e63"
                                radius: 3
                            }

                            Text {
                                width: 120
                                font.family: uiFamily
                                color: "#ffffff"
                                text: "Logout"
                                font.pixelSize: 18
                                font.bold: true
                            }
                            Layout.rightMargin: 15
                            Layout.preferredWidth: 130
                            Layout.fillWidth: true
                        }

                        ComboBox {
                            id: comboBox1
                            onCurrentIndexChanged: {
                                let jsonData = { menuID: "Logout", Logout: currentIndex }
                                qmlCommand(JSON.stringify(jsonData));
                            }
                            model: myModel
                            font.family: uiFamily
                            font.pointSize: 14
                            currentIndex: myCurrentIndexLogout
                            Layout.preferredWidth: 200
                            Layout.fillHeight: false

                            function getNameInModel(i) {
                                if (!myModel || i < 0 || i >= myModel.length) return ""
                                var it = myModel[i]
                                return it
                            }

                            delegate: ItemDelegate {
                                id: row2
                                font.family: uiFamily
                                width: ListView.view ? ListView.view.width : parent.width
                                highlighted: (index === comboBox1.currentIndex)

                                background: Rectangle {
                                    anchors.fill: parent
                                    color: row2.down    ? "#FF262626"   // กด: เข้มสุด
                                         : row2.hovered ? "#CC262626"   // โฮเวอร์: เข้ม
                                         : "#99262626"                 // ปกติ: เทาเข้มโปร่ง ~60%
                                }


                                contentItem: Row {
                                    spacing: 8
                                    Text {
                                        text: comboBox1.getNameInModel(index)   // <<<<< ใช้ index ของ delegate
                                        color: row2.highlighted ? "#FFFFFF" : "#808080"
                                        elide: Text.ElideRight
                                        font.family: uiFamily
                                    }
                                }

                                onClicked: {
                                    comboBox1.currentIndex = index
                                    cbPopup2.close()                   // << ปิดทันทีหลังเลือก
                                }
                            }

                            // ปรับ popup เองเพื่อใส่ ScrollBar + เฟด + ลูกศร
                            popup: Popup {
                                id: cbPopup2
                                y: comboBox1.height
                                width: comboBox1.width
                                font.family: uiFamily
                                padding: 0
                                closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
                                background: Rectangle {
                                    color: "#FF1E1E1E"
                                    radius: 6
                                    border.color: "#40FFFFFF"
                                    border.width: 1
                                }

                                contentItem: ListView {
                                    id: lv2
                                    model: comboBox1.model
                                    currentIndex: comboBox1.currentIndex
                                    delegate: comboBox1.delegate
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
                                    visible: lv2.contentY > 0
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
                                    visible: lv2.contentY < lv2.contentHeight - lv2.height - 1
                                    gradient: Gradient {
                                        GradientStop { position: 0.0; color: "transparent" }
                                        GradientStop { position: 1.0; color: "#C0000000" }
                                    }
                                }
                                // ลูกศรบน
                                Text {
                                    text: "\u25B2"              // ▲
                                    color: "#FFFFFF"
                                    font.family: uiFamily
                                    font.pixelSize: 10
                                    anchors.top: parent.top
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.topMargin: 2
                                    opacity: lv2.contentY > 0 ? 0.8 : 0.0
                                    Behavior on opacity { NumberAnimation { duration: 150 } }
                                }
                                // ลูกศรล่าง
                                Text {
                                    text: "\u25BC"              // ▼
                                    color: "#FFFFFF"
                                    font.family: uiFamily
                                    font.pixelSize: 10
                                    anchors.bottom: parent.bottom
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    anchors.bottomMargin: 2
                                    opacity: lv2.contentY < lv2.contentHeight - lv2.height - 1 ? 0.8 : 0.0
                                    Behavior on opacity { NumberAnimation { duration: 150 } }
                                }
                            }
                        }

                        Label {
                            id: label2
                            color: "#ffffff"
                            text: qsTr("Auto logout after inactivity")
                            font.family: uiFamily
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            font.pointSize: 14
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                        }
                    }


                }
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:800;width:1024}D{i:2}D{i:3}D{i:4}
}
##^##*/
