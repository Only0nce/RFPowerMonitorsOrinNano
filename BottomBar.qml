import QtQuick 2.8
import Qt.labs.settings 1.0
import QtQuick.Controls 2.1
import QtQuick.Controls.Material 2.1
import QtQuick.Layouts 1.0
import QtQuick.Window 2.2
import QtLocation 5.8
import QtGraphicalEffects 1.0
Item {
    width: 1024
    height: 150
    property alias homeButton: homeButton
    property alias displayButton: displayButton
    property alias powerButton: powerButton
    property alias settingButton: settingButton
    property int countLogin: 0
    property bool shutDownButton: false
    property bool shutDownInterlock: false

    Popup {
        id: authen
        modal: true
        focus: true
        closePolicy: Popup.NoAutoClose
        opacity: 0.98

        // วางบน contentItem ของหน้าต่าง (ไม่พึ่ง Overlay)
        parent: (Window.window && Window.window.contentItem) ? Window.window.contentItem : parent

        width: 460
        height: 240

        // จัดให้อยู่กลางหน้าต่าง
        x: Math.round(((parent ? parent.width  : Screen.width ) - width ) / 2)
        y: Math.round(((parent ? parent.height : Screen.height) - width*2.4 ) / 2)

        // Reset values every time the popup is opened
        onOpened: {
            countLogin = 0
            passwordField.text = ""
            hint.text = ""
            hint.color = "#9CCC65"
            showPass.checked = false


            // สำคัญ: ให้ช่องกรอกได้ active focus แล้วค่อยเปิดคีย์บอร์ด
            passwordField.focus = true
            passwordField.forceActiveFocus()
            Qt.callLater(function() { Qt.inputMethod.show() })   // เด้งคีย์บอร์ด
        }


        onClosed: {
            // โค้ดที่จะรันหลังป๊อปอัพปิดเสร็จแล้ว
            if(shutDownInterlock){
                console.log("onClosed shutDownInterlock",shutDownInterlock)
                contentDialog.open()
            }
        }

        // พื้นหลังป๊อปอัพ: เทาเข้ม + กรอบแดงดุดัน + เงาเข้ม
        background: Rectangle {
            anchors.fill: parent
            radius: 12
            border.color: "#FFFFFF"      // แดงดุดัน (crimson)
            border.width: 2
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#1A1A1A" }  // เทาเข้มมาก
                GradientStop { position: 1.0; color: "#101010" }
            }
            layer.enabled: true
            layer.effect: DropShadow {
                color: "#B0000000"       // เงาดำเข้ม
                radius: 22
                samples: 25
                horizontalOffset: 0
                verticalOffset: 10
            }
        }

        contentItem: ColumnLayout {
            anchors.fill: parent
            anchors.margins: 18
            spacing: 12

            // Header
            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                Rectangle { // แท็บแสงเล็ก ๆ ให้ดู modern
                    width: 6; height: 28; radius: 3
                    color: "#FF1744"
                    Layout.alignment: Qt.AlignVCenter
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Text {
                        text: "Authentication"
                        color: "#FFFFFF"
                        font.pixelSize: 20
                        font.bold: true
                        font.family: uiFamily
                        Layout.fillWidth: true
                    }
                    Text {
                        text: "Please enter your password to confirm access"
                        color: "#BDBDBD"
                        font.pixelSize: 14
                        font.family: uiFamily
                        wrapMode: Text.WordWrap
                        Layout.fillWidth: true
                    }
                }
            }

            // ช่องรหัสผ่าน + toggle Show
            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                TextField {
                    id: passwordField
                    Layout.fillWidth: true
                    height: 34
                    font.pixelSize: 14
                    font.family: uiFamily
                    leftPadding: 12
                    placeholderText: "Password"
                    placeholderTextColor: "#FFFFFF"
                    echoMode: showPass.checked ? TextInput.Normal : TextInput.Password
                    onAccepted: okButton.clicked()
                    color: showPass.checked ? "#FFFFFF" : "#000000"
                    // เคลียร์ข้อความ hint ทุกครั้งที่พิมพ์
                    // onTextChanged: {
                    //     hint.text = ""
                    //     hint.color = "#9CCC65"   // รีเซ็ตกลับเป็นสีปกติ (ถ้าต้องการ)
                    // }

                    background: Rectangle {
                        id: tfBg
                        radius: 8
                        color: "#262626"                 // เทาเข้มขึ้น
                        border.width: 1
                        border.color: passwordField.activeFocus ? "#FF1744" : "#5A5A5A"
                    }
                    // เอฟเฟ็กต์ focus นุ่ม ๆ
                    states: State {
                        name: "focused"; when: passwordField.activeFocus
                        PropertyChanges { target: tfBg; border.color: "#FF1744" }
                    }
                    transitions: Transition {
                        NumberAnimation { properties: "border.width"; duration: 120 }
                        ColorAnimation  { properties: "border.color"; duration: 120 }
                    }
                }

                // CheckBox แบบ single row, ไม่ซ้อน
                CheckBox {
                    id: showPass
                    Layout.alignment: Qt.AlignVCenter
                    indicator: null
                    contentItem: RowLayout {
                        spacing: 6
                        Rectangle {
                            id: indicatorRect
                            implicitWidth: 18
                            implicitHeight: 18
                            radius: 4
                            border.width: 1
                            border.color: "#E0E0E0"
                            color: showPass.checked ? "#FF1744" : "transparent"
                            Rectangle {
                                anchors.centerIn: parent
                                width: 10; height: 10; radius: 2
                                color: showPass.checked ? "#FFFFFF" : "transparent"
                            }
                        }
                        Text {
                            text: showPass.checked ? "Hide" : "Show"
                            color: "#E0E0E0"
                            font.family: uiFamily
                            verticalAlignment: Text.AlignVCenter
                            font.pixelSize: 14
                        }
                    }
                }
            }

            // Hint
            Text {
                id: hint
                color: passwordField.text.length >= 1 ? "#9CCC65" : "#EF9A9A"  // เขียวอุ่น / แดงอ่อน
            //     text: passwordField.text.length >= 6 ? "Looks good" : "อย่างน้อย 6 ตัวอักษร"
                visible: true
                font.pixelSize: 12
                font.family: uiFamily
            }

            // ปุ่มกด
            RowLayout {
                Layout.alignment: Qt.AlignRight
                Layout.fillWidth: true
                Layout.bottomMargin: 12    // <<< เพิ่ม margin ด้านล่าง
                spacing: 10

                // Cancel = พื้นหลังแดงหม่น (อันตราย)
                Button {
                    id: cancelButton
                    text: "Cancel"
                    font.family: uiFamily
                    implicitHeight: 42
                    implicitWidth: 92
                    background: Rectangle {
                        id: cancelBg
                        radius: 8
                        color: "#616161"    // แดงเข้มหม่น
                    }
                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: {
                        authen.close()
                        listView.currentIndex = 0
                    }
                    hoverEnabled: true
                    states: State {
                        name: "hover"
                        when: cancelButton.hovered   // ← ใช้ id ของปุ่มแทน
                        PropertyChanges { target: cancelBg; color: "#B71C1C" }
                    }
                }


                // OK = เขียวสบายตา / disable = เทา
                Button {
                    id: okButton
                    text: "OK"
                    font.family: uiFamily
                    enabled: passwordField.text.length >= 1
                    implicitHeight: 42
                    implicitWidth: 92
                    background: Rectangle {
                        id: okBg
                        radius: 8
                        color: okButton.enabled ? "#4CAF50" : "#616161"
                    }
                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        font.family: uiFamily
                        font.pixelSize: 14
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    hoverEnabled: true
                    states: State {
                        name: "hoverOk"; when: okButton.hovered && okButton.enabled
                        PropertyChanges { target: okBg; color: "#388E3C" }
                    }
                    onClicked: {
                        if(pwdMonitor === passwordField.text){
                            console.log("AUTH OK, password:", passwordField.text)
                            if(shutDownButton){
                                shutDownInterlock = true
                                myLogoutTimer.stop();
                            }
                            else{
                                shutDownInterlock = false
                                myLogoutTimer.restart();
                            }
                            authen.close()
                        }
                        else {
                            countLogin++
                            hint.text = "Invalid password " + countLogin
                            hint.color = "#EF9A9A"
                            console.log("pwdMonitor !== passwordField.text", passwordField.text)
                        }
                        if(countLogin >= 3){
                            authen.close()
                            hint.text = ""
                            hint.color = "#9CCC65"   // รีเซ็ตกลับเป็นสีปกติ (ถ้าต้องการ)
                            listView.currentIndex = 0
                        }
                        // authen.close()
                    }
                }
            }
        }
    }


    DropShadow {
        id: dropShadow
        anchors.fill: rectangle1
        horizontalOffset: 0//rectangle.height/100
        verticalOffset: 0//rectangle.height/100
        radius: rectangle1.radius
        visible: false
        samples: 9
        color: "#000000"//rectangle.color
        opacity: 1
        source: rectangle1
    }



    Rectangle {
        id: rectangle1
        // color: "#f2f2f2"
        border.color: "#9e9e9e"
        radius: 15
        anchors.rightMargin: 200
        anchors.leftMargin: 200
        anchors.bottomMargin: 10
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0; color: "#d5fff9" }
            GradientStop { position: 1; color: "#d9d9d9" }
        }

        RowLayout {
            anchors.leftMargin: 10
            anchors.left: parent.left
            spacing: 5
            anchors.rightMargin: 10
            anchors.bottomMargin: 10
            anchors.topMargin: 10
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.right: parent.right


            Rectangle {
                id: rectangle5
                width: 200
                height: 200
                color: "#ffffff"
                Layout.fillHeight: true
                Layout.preferredWidth: 1
            }

            ToolButton {
                id: homeButton
                width: height*1.5
                opacity: 0.8
                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: homeButton.down ? "#F6F6F6"
                          : homeButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    id: homeButtonPic
                    anchors.fill: parent
                    fillMode: Image.PreserveAspectFit
                    source: "images/home_gray.png"
                    verticalAlignment: Image.AlignVCenter
                    horizontalAlignment: Image.AlignHCenter
                }
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.preferredWidth: height*1.5
            }

            Rectangle {
                id: rectangle4
                width: 200
                height: 200
                color: "#ffffff"
                Layout.fillHeight: true
                Layout.preferredWidth: 1
            }




            ToolButton {
                id: settingButton
                width: height*1.5
                opacity: 0.7
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.preferredWidth: height*1.5
                Layout.fillHeight: true
                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: settingButton.down ? "#F6F6F6"
                          : settingButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    fillMode: Image.PreserveAspectFit
                    anchors.fill: parent
                    horizontalAlignment: Image.AlignHCenter
                    source: "images/setting_gray.png"
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    shutDownButton = false
                    if(!logoutTimeoutState)
                        authen.open()   // ← เปลี่ยนจาก setPwdPopup.open() เป็น authen.open()
                    else
                        authen.close()   // ← เปลี่ยนจาก setPwdPopup.open() เป็น authen.open()
                }
            }
            Rectangle {
                id: rectangle2
                width: 200
                height: 200
                color: "#ffffff"
                Layout.fillHeight: true
                Layout.preferredWidth: 1
            }

            ToolButton {
                id: displayButton
                width: height*1.5
                opacity: 0.8
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.fillHeight: true
                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: displayButton.down ? "#F6F6F6"
                          : displayButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    fillMode: Image.PreserveAspectFit
                    anchors.fill: parent
                    horizontalAlignment: Image.AlignHCenter
                    source: "images/brightness.png"
                    verticalAlignment: Image.AlignVCenter
                }
                Layout.preferredWidth: height*1.5
            }

            Rectangle {
                id: rectangle10
                width: 200
                height: 200
                color: "#ffffff"
                Layout.preferredWidth: 1
                Layout.fillHeight: true
            }

            ToolButton {
                id: powerButton
                width: height*1.5
                opacity: 0.8
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.preferredWidth: height*1.5
                Layout.fillHeight: true
                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: powerButton.down ? "#F6F6F6"
                          : powerButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    anchors.fill: parent
                    source: "images/powerButton.png"
                    horizontalAlignment: Image.AlignHCenter
                    fillMode: Image.PreserveAspectFit
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    authen.open()   // ← เปลี่ยนจาก setPwdPopup.open() เป็น authen.open()
                    shutDownButton = true
                }
            }


            Rectangle {
                id: rectangle3
                width: 200
                height: 200
                color: "#ffffff"
                Layout.fillHeight: true
                Layout.preferredWidth: 1
            }
        }
    }
}


/*##^##
Designer {
    D{i:0;width:1200}
}
##^##*/
