import QtQuick 2.8
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtQuick.Window 2.2
import QtGraphicalEffects 1.0

Popup {
    id: root
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    // ให้ตัว Popup เองยึดขนาด overlay เสมอ
    x: 0; y: 0
    width: Overlay.overlay ? Overlay.overlay.width : (parent ? parent.width : width)
    height: Overlay.overlay ? Overlay.overlay.height : (parent ? parent.height : height)

    // ---- API ที่เรียกใช้จากภายนอก ----
    property string titleText: "Enter password"
    property string messageText: "Please enter password to continue."
    property int    minLength: 6
    // อ่านรหัสผ่านจากภายนอก (ถ้าจำเป็น)
    property alias  passwordText: passwordField.text
    // ส่งผลลัพธ์ออกไป
    signal accepted(string password)
    signal canceled()

    background: Rectangle {
        anchors.fill: parent
        color: "#AA000000"    // ม่านดำโปร่งใส
    }

    contentItem: Item {
        width: Overlay.overlay ? Overlay.overlay.width : root.width
        height: Overlay.overlay ? Overlay.overlay.height : root.height

        Rectangle {
            id: card
            width: Math.min(parent.width - 40, 440)
            height: confirmCheckBox.checked ? 290 : 250
            radius: 14
            color: "#222222"
            border.color: "#FF4081"
            border.width: 2
            anchors.centerIn: Overlay.overlay   // << จัดกลางเทียบทั้งหน้าต่าง

            layer.enabled: true
            layer.effect: DropShadow {
                color: "#80000000"
                radius: 12
                samples: 17
                horizontalOffset: 0
                verticalOffset: 6
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 10

                Label {
                    text: root.titleText
                    color: "white"
                    font.family: uiFamily
                    font.bold: true
                    font.pixelSize: 18
                    Layout.fillWidth: true
                }

                Label {
                    text: root.messageText
                    color: "#DDDDDD"
                    font.family: uiFamily
                    wrapMode: Text.WordWrap
                    Layout.fillWidth: true
                }

                // ช่องรหัสผ่าน + ปุ่มโชว์
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    TextField {
                        id: passwordField
                        Layout.fillWidth: true
                        font.family: uiFamily
                        placeholderText: "Password"
                        echoMode: showPass.checked ? TextInput.Normal : TextInput.Password
                        selectByMouse: true
                        focus: true
                        onAccepted: okButton.clicked()
                        background: Rectangle {
                            radius: 8
                            color: "#333333"
                            border.color: "#888"
                            border.width: 1
                        }
                    }

                    CheckBox {
                        id: showPass
                        text: "Show"
                        font.family: uiFamily
                        Layout.alignment: Qt.AlignVCenter
                    }
                }

                // เปิด/ปิด ช่องยืนยันรหัสผ่าน
                CheckBox {
                    id: confirmCheckBox
                    text: "Confirm password"
                    font.family: uiFamily
                    checked: false
                }

                TextField {
                    id: confirmField
                    visible: confirmCheckBox.checked
                    Layout.fillWidth: true
                    placeholderText: "Confirm password"
                    font.family: uiFamily
                    echoMode: showPass.checked ? TextInput.Normal : TextInput.Password
                    onAccepted: okButton.clicked()
                    background: Rectangle {
                        radius: 8
                        color: "#333333"
                        border.color: "#888"
                        border.width: 1
                    }
                }

                // ข้อความแจ้งเตือนเงื่อนไข
                Label {
                    id: errorLabel
                    Layout.fillWidth: true
                    color: "#FF6B6B"
                    font.family: uiFamily
                    wrapMode: Text.WordWrap
                    visible: text.length > 0
                    text: {
                        if (passwordField.text.length < root.minLength)
                            return "ต้องมีอย่างน้อย " + root.minLength + " ตัวอักษร"
                        if (confirmField.visible && confirmField.text !== passwordField.text)
                            return "รหัสผ่านไม่ตรงกัน"
                        return ""
                    }
                }

                // ปุ่มกด
                RowLayout {
                    Layout.alignment: Qt.AlignRight
                    Layout.fillWidth: true
                    spacing: 10

                    Button {
                        text: "Cancel"
                        font.family: uiFamily
                        onClicked: { root.canceled(); root.close(); }
                    }

                    Button {
                        id: okButton
                        text: "OK"
                        font.family: uiFamily
                        enabled: errorLabel.text === "" && passwordField.text.length > 0
                        onClicked: {
                            if (!enabled) return
                            root.accepted(passwordField.text)
                            root.close()
                        }
                    }
                }
            }
        }
    }
}
