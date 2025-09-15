import QtQuick 2.8
import Qt.labs.settings 1.0
import QtQuick.Controls 2.2
import QtQuick.Controls.Material 2.1
import QtQuick.Layouts 1.0
import QtQuick.Window 2.2
import QtLocation 5.8
Item {
    property real row: 8
    property real column: 1

    id: addSNMPPage
    Material.theme: Material.Dark
    Material.accent: "#E91E63"
    property real snmpID: 0

    Component.onCompleted: {
        if (currentSNMPIDsettingup == 0)
        {
            element.text = "New Receiver"
            profileName.text = ""
            profileName.placeholderText = "Profile Name"
            oidFrequency.text = ""
            oidFrequency.placeholderText = "OID Frequency"
            oidRSSI.text = ""
            oidRSSI.placeholderText = "OID RSSI"
            removeSNMP.opacity = 0
            removeSNMP.enabled = false   // <--- ปิดการใช้งานปุ่ม
            snmpID = currentSNMPIDsettingup
        }
        else
        {
            var currentSNMPIndex = checkCurrentOidCommand(currentSNMPIDsettingup)
            element.text = "Edit Receiver"
            profileName.text            = listOidCommand.get(currentSNMPIndex).name
            oidFrequency.text       = listOidCommand.get(currentSNMPIndex).freq
            oidRSSI.text       = listOidCommand.get(currentSNMPIndex).rssi
            removeSNMP.opacity = 0.8
            removeSNMP.enabled = true   // <--- ปิดการใช้งานปุ่ม
            snmpID = currentSNMPIDsettingup
        }
    }

    // onSnmpIDChanged: {
    //     if (currentSNMPIDsettingup == 0)
    //     {
    //         profileName.text = ""
    //         profileName.placeholderText = "Profile Name"
    //         oidFrequency.text = ""
    //         oidFrequency.placeholderText = "OID Frequency"
    //         oidRSSI.text = ""
    //         oidRSSI.placeholderText = "OID RSSI"
    //         snmpID = currentSNMPIDsettingup
    //     }
    //     else
    //     {
    //         var currentSNMPIndex = checkCurrentOidCommand(currentSNMPIDsettingup)
    //         element.text = "Edit SNMP"
    //         // profileName.text            = listOidCommand.get(currentSNMPIndex).name
    //         // oidFrequency.text       = listOidCommand.get(currentSNMPIndex).freq
    //         // oidRSSI.text       = listOidCommand.get(currentSNMPIndex).rssi
    //         // snmpID = currentSNMPIDsettingup
    //     }
    // }

    function showAlert(message) {
        alertText.text = message
        errorPopup.open()
    }

    Popup {
        id: errorPopup
        width: 400
        height: 300
        modal: true
        focus: true
        dim: true
        font.family: uiFamily

        x: Math.round((parent.width - width) / 2)
        y: Math.round((parent.height - height) / 2)


        background: Rectangle {
            color: "#5E5E5E"
            radius: 10
            // border.color: "#000000"  // กรอบฟ้าเหมือนในภาพ
            border.width: 2
        }

        Column {
            anchors.centerIn: parent
            spacing: 20
            width: parent.width - 40

            Image {
                // source: "qrc:/icons/error_icon.png" // ❗ใส่ path ไอคอน error (หรือใช้ Emoji)
                sourceSize.width: 50
                sourceSize.height: 50
                anchors.horizontalCenter: parent.horizontalCenter
                fillMode: Image.PreserveAspectFit
            }

            Text {
                text: "WARNING!"
                color: "red"
                font.family: uiFamily
                font.bold: true
                font.pointSize: 20
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }

            // Text {
            //     text: "Thank you for your request\nWe are unable to continue process"
            //     color: "#222"
            //     font.pointSize: 14
            //     wrapMode: Text.Wrap
            //     horizontalAlignment: Text.AlignHCenter
            //     anchors.horizontalCenter: parent.horizontalCenter
            // }

            Text {
                id: alertText
                text: "Please try again to complete the process"
                color: "#FFF"
                font.family: uiFamily
                font.pointSize: 12
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Button {
                text: "Try again"
                font.family: uiFamily
                background: Rectangle {
                    color: "orange"
                    radius: 6
                }
                font.bold: true
                font.pointSize: 14
                width: 140
                height: 40
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: {
                    errorPopup.close()
                }
            }
        }
    }

    Popup {
        id: removeTransmitterDialog
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        x: Math.round((parent.width - width) / 2)
        y: Math.round((parent.height - height) / 2)
        width: 420
        height: 240
        implicitWidth: 0
        dim: true
        modal: true
        clip: false
        font.family: uiFamily
        //        dragMargin: 0
        //        edge: Qt.TopEdge
        Material.background:  "#00000000"
        RemoveItemDialog{
            anchors.fill: parent
            title: "Remove Receiver!"
            abort.onClicked: {
                removeTransmitterDialog.close()
            }
            accepted.onClicked: {
                qmlCommand("{\"menuID\":\"removeSNMP\", \"id\":"+ currentSNMPIDsettingup +"}")
                removeTransmitterDialog.close()
                currentSNMPIDsettingup = 0
                // transmitterData = ""
                profileName.text = ""
                profileName.placeholderText = "Profile Name"
                oidRSSI.text = ""
                oidRSSI.placeholderText = "OID RSSI"
                // transmitterID = currentSNMPIDsettingup
                oidFrequency.text = ""
                oidFrequency.placeholderText = "OID Frequency"
            }
        }
    }

    Rectangle {
        id: rectangle
        width: parent.width*0.3
        height: parent.height
        color: "#00000000"
        anchors.left: parent.left
        anchors.leftMargin: 0
        GridView {
            id: gridView
            anchors.bottomMargin: 10
            anchors.topMargin: 10
            anchors.rightMargin: 0
            anchors.leftMargin: 0
            anchors.fill: parent
            clip: true
            flow: GridView.FlowLeftToRight
            contentHeight: (height/row)
            contentWidth: (width/column)
            cellHeight: height/row
            cellWidth: width/column
            delegate: Item {
                id: itemMonitor
                height: gridView.cellHeight
                width: gridView.cellWidth
                SNMPListButton {
                    height: (gridView.height/row)*0.95
                    width: (gridView.width/column)*0.95
                    anchors.centerIn: parent
                    iconName: name
                    buttonID: index
                    freqVal: freq
                    rssiVal: rssi
                    backButtonImage.source: source
                    setfocus: buttonID==currentSNMPIDsettingup
                    button.onClicked: {
                        currentSNMPIDsettingup = buttonID
                        // console.log("iconName:",iconName, " freqVal:",freqVal, " rssiVal:",rssiVal, " buttonID:", buttonID)
                        if (currentSNMPIDsettingup != 0){
                            element.text = "Edit Receiver"
                            profileName.text            = iconName
                            oidFrequency.text       = freqVal
                            oidRSSI.text       = rssiVal
                            // removeSNMP.visible = true
                            removeSNMP.opacity = 0.8
                            removeSNMP.enabled = true   // <--- ปิดการใช้งานปุ่ม
                        }
                        else
                        {
                            element.text = "New Receiver"
                            profileName.text            = ""
                            oidFrequency.text       = ""
                            oidRSSI.text       = ""
                            // removeSNMP.visible = false
                            removeSNMP.opacity = 0
                            removeSNMP.enabled = false   // <--- ปิดการใช้งานปุ่ม
                        }
                        snmpID = currentSNMPIDsettingup
                    }
                }
            }
            model: listOidCommand
        }
    }

    Rectangle {
        id: rectangle1
        width: parent.width*0.7
        height: parent.height*1.1
        // color: "#00040404"
        color: "#cc26282b"
        anchors.right: parent.right

        RowLayout {
            id: rowLayout1
            anchors.fill: parent
            anchors.leftMargin: 0
            anchors.rightMargin: 0
            anchors.topMargin: -48
            anchors.bottomMargin: 48
            RowLayout {
                id: rowLayout2
                x: 0
                y: 0
                Layout.margins: 15
                ColumnLayout {
                    id: columnLayout3
                    Text {
                        color: "#ccffffff"
                        text: qsTr("Name")
                        font.family: uiFamily
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 50
                    }

                    Text {
                        visible: false
                        color: "#ccffffff"
                        text: qsTr("IPAddress")
                        font.family: uiFamily
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 50
                    }

                    Text {
                        color: "#ccffffff"
                        text: qsTr("Frequency")
                        font.family: uiFamily
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 50
                    }


                    Text {
                        color: "#ccffffff"
                        text: qsTr("RSSI")
                        font.family: uiFamily
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 50
                    }

                    Text {
                        opacity: 0
                        visible: true
                        color: "#ccffffff"
                        text: qsTr("IPAddress")
                        font.family: uiFamily
                        font.pixelSize: 16
                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 50
                    }

                }

                ColumnLayout {
                    id: columnLayout
                    Text {
                        id: element
                        color: "#ccffffff"
                        text: "New SNMP"
                        font.family: uiFamily
                        font.pixelSize: 24
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.rightMargin: 50
                        font.bold: true
                        Layout.preferredHeight: 50
                        Layout.fillWidth: true
                    }

                    TextField {
                        id: profileName
                        opacity: 0.8
                        font.family: uiFamily
                        placeholderText: "Profile Name"
                        // onAccepted: { transmitterType.popup.visible = true }
                        font.pointSize: 16
                        Layout.preferredWidth: 350
                        Layout.preferredHeight: 50
                        Layout.fillWidth: true
                    }


                    TextField {
                        id: ipaddress
                        opacity: 0.8
                        font.family: uiFamily
                        visible: false
                        placeholderText: "IPAddres"
                        inputMethodHints: Qt.ImhDigitsOnly
                        font.pointSize: 16
                        Layout.preferredWidth: 350
                        Layout.preferredHeight: 50
                        Layout.fillWidth: true
                    }

                    TextField {
                        id: oidFrequency
                        opacity: 0.8
                        font.family: uiFamily
                        placeholderText: "OID Frequency"
                        // inputMethodHints: Qt.ImhDigitsOnly
                        // ปิด auto uppercase / auto capital letter
                        inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                        font.pointSize: 16
                        Layout.preferredWidth: 350
                        Layout.preferredHeight: 50
                        Layout.fillWidth: true
                    }



                    TextField {
                        id: oidRSSI
                        opacity: 0.8
                        font.family: uiFamily
                        placeholderText: "OID RSSI"
                        // inputMethodHints: Qt.ImhDigitsOnly
                        // ปิด auto uppercase / auto capital letter
                        inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                        font.pointSize: 16
                        Layout.preferredWidth: 350
                        Layout.preferredHeight: 50
                        Layout.fillWidth: true
                    }



                    RowLayout {
                        id: rowLayout
                        ToolButton {
                            id: backToTransmitterConf
                            opacity: 0.8
                            font.family: uiFamily
                            onClicked: {
                                stackView.pop()
                                listView.currentIndex -= 1
                            }
                            contentItem: Rectangle {
                                id: rectangle2
                                color: "#cc26282b"
                                radius: height*0.05
                                anchors.fill: parent
                                Label {
                                    id: label12
                                    text: qsTr("Back")
                                    font.family: uiFamily
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.top: parent.top
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                    font.pointSize: 16
                                    font.capitalization: Font.AllUppercase
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 55
                            Layout.fillWidth: true
                            Layout.fillHeight: false
                        }

                        ToolButton {
                            id: saveToSNMPConf
                            opacity: 0.8
                            font.family: uiFamily
                            onClicked: {
                                // console.log("profileName",profileName.text," oidFrequency",oidFrequency.text," oidRSSI", oidRSSI.text, " snmpID:",snmpID)
                                if(profileName.text === ""){
                                    showAlert("Profile name is invalid!")
                                }
                                else if(profileName.length > 50){
                                    showAlert("profileName maximum length is 50 characters!")
                                }
                                else if(oidFrequency.text === ""){
                                    showAlert("Frequency command is invalid!")
                                }
                                else if(oidFrequency.length > 50){
                                    showAlert("oidFrequency maximum length is 50 characters!")
                                }
                                else if(oidRSSI.text === ""){
                                    // showAlert("RSSI command is invalid!")
                                }
                                else if(oidRSSI.length > 50){
                                    showAlert("oidRSSI maximum length is 50 characters!")
                                }

                                var menuID = "";

                                if(snmpID == 0){
                                    menuID = "addSNMP";
                                }
                                else{
                                    menuID = "updateSNMP";
                                }

                                var SNMPDataObject = {
                                    menuID: menuID,
                                    snmpID: parseInt(snmpID),
                                    profileName: profileName.text,
                                    oidFrequency: oidFrequency.text,  // ✅ สำหรับ ComboBox
                                    oidRSSI: oidRSSI.text
                                };
                                var SNMPData = JSON.stringify(SNMPDataObject);
                                console.log("SNMPData:",SNMPData)
                                qmlCommand(SNMPData)

                                currentSNMPIDsettingup = 0
                                profileName.text = ""
                                oidFrequency.text = ""
                                oidRSSI.text = ""
                                snmpID = currentSNMPIDsettingup
                                listView.currentIndex -= 1
                            }
                            contentItem: Rectangle {
                                id: rectangle3
                                color: "#cc26282b"
                                radius: height*0.05
                                anchors.fill: parent
                                Label {
                                    id: label13
                                    text: qsTr("SAVE")
                                    font.family: uiFamily
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.top: parent.top
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                    font.pointSize: 16
                                    font.capitalization: Font.AllUppercase
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 55
                            Layout.fillWidth: true
                            Layout.fillHeight: false
                        }
                    }



                    ToolButton {
                        id: removeSNMP
                        opacity: 0.8
                        visible: true
                        enabled: false   // <--- ปิดการใช้งานปุ่ม
                        font.family: uiFamily
                        onClicked: { removeTransmitterDialog.open() }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                text: qsTr("REMOVE")
                                font.family: uiFamily
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 16
                                font.capitalization: Font.AllUppercase
                            }
                        }
                        Layout.preferredHeight: 55
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                    }


                }
            }
        }
        
    }

}
