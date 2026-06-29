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

    property int formFieldHeight: 40
    property int formFieldFontPx: 22
    property int formFieldTopPadding: 14
    property int formFieldBottomPadding: 2
    property color formTextColor: "#ffffff"
    property color formPlaceholderColor: "#66ffffff"
    property color formUnderlineColor: "#66ffffff"

    id: addSNMPPage
    Material.theme: Material.Dark
    Material.accent: "#E91E63"
    property real snmpID: 0

    Component.onCompleted: {
        if (currentSNMPIDsettingup === 0) {
            clearForm()
        } else {
            var currentSNMPIndex = checkCurrentOidCommand(currentSNMPIDsettingup)
            loadForm(currentSNMPIndex)
        }
    }

    onSnmpIDChanged: {
        if (snmpID === 0) {
            clearForm()
        } else {
            var idx = checkCurrentOidCommand(snmpID)
            loadForm(idx)
        }
    }

    Connections {
        target: window
        enabled: window !== null

        function onOidCommandUpdated(updatedSnmpId) {
            console.log("[SNMPAddEdit] onOidCommandUpdated", updatedSnmpId,
                        "currentSNMPIDsettingup =", currentSNMPIDsettingup,
                        "snmpID =", snmpID)

            if (Number(updatedSnmpId) === Number(currentSNMPIDsettingup) ||
                Number(updatedSnmpId) === Number(snmpID)) {
                var idx = checkCurrentOidCommand(updatedSnmpId)
                loadForm(idx)
            }
        }
    }

    function clearForm() {
        element.text = "New SNMP"

        profileName.text = ""
        community.text = "public"
        portId.text = "161"
        intervalId.text = "2000"
        oidFrequency.text = ""
        oidRSSI.text = ""
        statusId.text = ""
        sqlId.text = ""

        removeSNMP.opacity = 0
        removeSNMP.enabled = false
        snmpID = 0
    }

    function loadForm(index) {
        if (index < 0)
            return

        var item = listOidCommand.get(index)

        element.text = "Edit SNMP"
        profileName.text = item.name !== undefined ? item.name : ""
        community.text = item.snmpCommunity !== undefined ? item.snmpCommunity : "public"
        portId.text = item.snmpPort !== undefined ? item.snmpPort : "161"
        intervalId.text = item.pollInterval !== undefined ? item.pollInterval : "2000"
        oidFrequency.text = item.oidFrequency !== undefined ? item.oidFrequency :
                            (item.freq !== undefined ? item.freq : "")
        oidRSSI.text = item.oidRssi !== undefined ? item.oidRssi :
                       (item.rssi !== undefined ? item.rssi : "")
        statusId.text = item.oidStatus !== undefined ? item.oidStatus : ""
        sqlId.text = item.oidSqlLevel !== undefined ? item.oidSqlLevel : ""

        removeSNMP.opacity = 0.8
        removeSNMP.enabled = true
        snmpID = item.index
    }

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
                clearForm()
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
                    buttonID: model.index
                    freqVal: freq
                    rssiVal: rssi
                    radioStatus:oidStatus
                    sqlLevel:oidSqlLevel
                    community: snmpCommunity
                    port: snmpPort
                    interval: pollInterval
                    backButtonImage.source: source
                    setfocus: buttonID==currentSNMPIDsettingup
                    button.onClicked: {
                        currentSNMPIDsettingup = buttonID

                        if (currentSNMPIDsettingup !== 0) {
                            var currentSNMPIndex = checkCurrentOidCommand(currentSNMPIDsettingup)
                            loadForm(currentSNMPIndex)
                        } else {
                            clearForm()
                        }
                    }
                }
            }
            model: listOidCommand
        }
    }

    Rectangle {
        id: rectangle1
        width: parent.width * 0.7
        height: parent.height
        anchors.right: parent.right
        color: "#cc26282b"
        clip: true

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            Text {
                id: element
                text: "New SNMP"
                color: "#ccffffff"
                font.family: uiFamily
                font.pixelSize: 24
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                Layout.fillWidth: true
                Layout.preferredHeight: 36
            }

            GridLayout {
                columnSpacing: 12
                columns: 4
                rowSpacing: 12
                Layout.fillWidth: true

                Text {
                    text: qsTr("Name")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredWidth: 70
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: profileName
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "Profile Name"
                    placeholderTextColor: formPlaceholderColor
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("Community")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredWidth: 90
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: community
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "Community"
                    placeholderTextColor: formPlaceholderColor
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("Port")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: portId
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "Port"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhDigitsOnly
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("Interval")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: intervalId
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "Interval"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhDigitsOnly
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }
            }

            GridLayout {
                columns: 2
                columnSpacing: 12
                rowSpacing: 10
                Layout.fillWidth: true

                Text {
                    text: qsTr("OID Frequency")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredWidth: 140
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: oidFrequency
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "OID Frequency"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("OID RSSI")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: oidRSSI
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "OID RSSI"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("OID Radio Status")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: statusId
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "OID Radio Status"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }

                Text {
                    text: qsTr("OID SQL Level")
                    color: "#ccffffff"
                    font.family: uiFamily
                    font.pixelSize: 16
                    verticalAlignment: Text.AlignVCenter
                    Layout.preferredHeight: formFieldHeight
                }
                TextField {
                    id: sqlId
                    opacity: 0.8
                    font.family: uiFamily
                    font.pixelSize: formFieldFontPx
                    color: formTextColor
                    placeholderText: "OID SQL Level"
                    placeholderTextColor: formPlaceholderColor
                    inputMethodHints: Qt.ImhPreferLowercase | Qt.ImhNoAutoUppercase
                    leftPadding: 0
                    rightPadding: 0
                    topPadding: formFieldTopPadding
                    bottomPadding: formFieldBottomPadding
                    renderType: Text.NativeRendering
                    Layout.fillWidth: true
                    Layout.preferredHeight: formFieldHeight
                    background: Rectangle {
                        color: "transparent"
                        Rectangle {
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.bottom: parent.bottom
                            height: 1
                            color: formUnderlineColor
                        }
                    }
                }
            }

            Item {
                Layout.fillHeight: true
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                spacing: 10

                ToolButton {
                    id: backToTransmitterConf
                    opacity: 0.8
                    font.family: uiFamily
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50

                    onClicked: {
                        stackView.pop()
                        listView.currentIndex -= 1
                    }

                    contentItem: Rectangle {
                        color: "#cc26282b"
                        radius: height * 0.05
                        anchors.fill: parent

                        Label {
                            text: qsTr("BACK")
                            font.family: uiFamily
                            anchors.centerIn: parent
                            font.pointSize: 16
                            font.capitalization: Font.AllUppercase
                        }
                    }
                }

                ToolButton {
                    id: saveToSNMPConf
                    opacity: 0.8
                    font.family: uiFamily
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50

                    onClicked: {
                        if (profileName.text === "") {
                            showAlert("Profile name is invalid!")
                            return
                        } else if (profileName.text.length > 50) {
                            showAlert("profileName maximum length is 50 characters!")
                            return
                        } else if (oidFrequency.text === "") {
                            showAlert("Frequency command is invalid!")
                            return
                        } else if (oidFrequency.text.length > 100) {
                            showAlert("oidFrequency maximum length is 100 characters!")
                            return
                        } else if (oidRSSI.text.length > 100) {
                            showAlert("oidRSSI maximum length is 100 characters!")
                            return
                        }

                        var menuID = (snmpID === 0) ? "addSNMP" : "updateSNMP"

                        var SNMPDataObject = {
                            menuID: menuID,
                            snmpID: parseInt(snmpID),
                            name: profileName.text,
                            community: community.text,
                            port: portId.text,
                            intervalMs: parseInt(intervalId.text),
                            oidFrequency: oidFrequency.text,
                            oidRSSI: oidRSSI.text,
                            oidRadioStatus: statusId.text,
                            oidSQLLevel: sqlId.text
                        }

                        var SNMPData = JSON.stringify(SNMPDataObject)
                        console.log("SNMPData:", SNMPData)
                        qmlCommand(SNMPData)

                        currentSNMPIDsettingup = 0
                        clearForm()
                        listView.currentIndex -= 1
                    }

                    contentItem: Rectangle {
                        color: "#cc26282b"
                        radius: height * 0.05
                        anchors.fill: parent

                        Label {
                            text: qsTr("SAVE")
                            font.family: uiFamily
                            anchors.centerIn: parent
                            font.pointSize: 16
                            font.capitalization: Font.AllUppercase
                        }
                    }
                }
            }

            ToolButton {
                id: removeSNMP
                opacity: enabled ? 0.8 : 0.35
                visible: true
                enabled: false
                font.family: uiFamily
                Layout.fillWidth: true
                Layout.preferredHeight: 50

                onClicked: {
                    removeTransmitterDialog.open()
                }

                contentItem: Rectangle {
                    color: "#cc26282b"
                    radius: height * 0.05
                    anchors.fill: parent

                    Label {
                        text: qsTr("REMOVE")
                        font.family: uiFamily
                        anchors.centerIn: parent
                        font.pointSize: 16
                        font.capitalization: Font.AllUppercase
                    }
                }
            }
        }
    }


}
