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
    property real frequencyEdit: 0
    property bool textControl: false
    property bool swtichControl: true
    property int oidSelect: 0

    property double valWarningVSWR: 0
    property double valAlertVSWR: 0
    property int valInterval: 0

    property bool stateWarningRssi:false
    property bool stateAlertRssi:false
    property bool stateInterval:false

    property string displayTextColor: "white"

    id: addTransmittersPage
    Material.theme: Material.Dark
    Material.accent: "#E91E63"
    property real transmitterID: 0
    property string transmitterData: ""
    Component.onCompleted: {
        if (currentTxIDsettingup == 0)
        {
            transmitterData = ""
            transmitterName.text = ""
            transmitterName.placeholderText = "Power Sensor Name"
            transmitterIpAddress.text = ""
            transmitterIpAddress.placeholderText = "000.000.000.000"
            maxPower.text = ""
            maxPower.placeholderText = "Power Sensor Power Max (Watt)"
            warningPower.text = ""
            warningPower.placeholderText = "Power Sensor Power Max (Watt)"
            alertPower.text = ""
            alertPower.placeholderText = "Power Sensor Power Max (Watt)"
            transmitterID = currentTxIDsettingup
            transmitterFrequency.text = ""
            transmitterFrequency.placeholderText = "Frequency (Hz)"
            receiveIpAddress.text = ""
            receiveIpAddress.placeholderText = "000.000.000.000"
            swtichControl = false
            switch1.checked = true
            oid1.enabled = true
            oid1.currentIndex = 0

            alertRssi.text = ""
            warningRssi.text = ""
            valWarningVSWR = 1.00
            valAlertVSWR = 1.00
            valInterval = 1
            receiveIpAddress.readOnly = false
            stateAlertRssi = false
            stateWarningRssi = false
            stateInterval = true
            displayTextColor = "white"
            // console.log("if swtichControl:",swtichControl)
        }
        else
        {
            if (currentTxIDsettingup !== 0) refreshTransmitterForm()
            element.text = "Edit Power Sensor"
            var currentTransmitterIndex = checkCurrentTransmitterList(currentTxIDsettingup)
            transmitterData = ""
            transmitterName.text            = listTransmitter.get(currentTransmitterIndex).name
            transmitterIpAddress.text       = listTransmitter.get(currentTransmitterIndex).ipaddress
            maxPower.text = listTransmitter.get(currentTransmitterIndex).maxWPower
            warningPower.text       = listTransmitter.get(currentTransmitterIndex).warningWPower
            alertPower.text       = listTransmitter.get(currentTransmitterIndex).alertWPower
            transmitterFrequency.text       = (listTransmitter.get(currentTransmitterIndex).freq*1).toFixed(0);
            transmitterID = currentTxIDsettingup
            swtichControl = true
            switch1.checked = false
            oid1.enabled = false
            if(switch1.checked == true){
                console.log("switch1 true");
                receiveIpAddress.readOnly = false
                oid1.enabled = true;
                textControl = true
                stateWarningRssi = false
                stateAlertRssi = false
                stateInterval = true
                displayTextColor = "white"
            }
            else{
                console.log("switch1 false");
                receiveIpAddress.readOnly = true
                oid1.enabled = false;
                // oid2.opacity = 0.0
                // oid2.readOnly = true
                textControl = false
                stateWarningRssi = true
                stateAlertRssi = true
                stateInterval = false
                displayTextColor = "gray"
            }
            receiveIpAddress.text = listTransmitter.get(currentTransmitterIndex).receive_ipaddress
            switch1.checked = listTransmitter.get(currentTransmitterIndex).receive_enable
            oid1.currentIndex = listTransmitter.get(currentTransmitterIndex).oid

            warningRssi.text = listTransmitter.get(currentTransmitterIndex).warningRssi
            alertRssi.text = listTransmitter.get(currentTransmitterIndex).alertRssi
            valAlertVSWR = listTransmitter.get(currentTransmitterIndex).alertVSWR
            valWarningVSWR = listTransmitter.get(currentTransmitterIndex).warningVSWR
            valInterval = listTransmitter.get(currentTransmitterIndex).interval
            console.log("else oidSelect:",oidSelect)
        }
    }

    onTransmitterIDChanged: {
        if (transmitterID == 0)
        {
            element.text = "New Power Sensor"
            transmitterData = ""
            transmitterName.text = ""
            transmitterName.placeholderText = "Power Sensor Name"
            transmitterIpAddress.text = ""
            transmitterIpAddress.placeholderText = "000.000.000.000"
            maxPower.text = ""
            maxPower.placeholderText = "Power Sensor Power Max (Watt)"
            warningPower.text = ""
            warningPower.placeholderText = "Power Sensor Power Max (Watt)"
            alertPower.text = ""
            alertPower.placeholderText = "Power Sensor Power Max (Watt)"
            transmitterID = currentTxIDsettingup
            transmitterFrequency.text = ""
            transmitterFrequency.placeholderText = "Frequency (Hz)"
            receiveIpAddress.text = ""
            receiveIpAddress.placeholderText = "000.000.000.000"
            swtichControl = false
            switch1.checked = true
            oid1.enabled = true
            oid1.currentIndex = 0
            alertRssi.text = ""
            warningRssi.text = ""
            valWarningVSWR = 1.00
            valAlertVSWR = 1.00
            valInterval = 1
            receiveIpAddress.readOnly = false
            stateAlertRssi = false
            stateWarningRssi = false
            stateInterval = true
            displayTextColor = "white"
        }
        else
        {
            if (currentTxIDsettingup !== 0) refreshTransmitterForm()
            var currentTransmitterIndex = checkCurrentTransmitterList(currentTxIDsettingup)
            transmitterData = ""
            element.text = "Edit Power Sensor"
            swtichControl = true
            switch1.checked = false
            oid1.enabled = false
            if(switch1.checked == true){
                console.log("switch1 true");
                receiveIpAddress.readOnly = false
                oid1.enabled = true;
                textControl = true
                stateWarningRssi = false
                stateAlertRssi = false
                stateInterval = true
                displayTextColor = "white"
            }
            else{
                console.log("switch1 false");
                receiveIpAddress.readOnly = true
                oid1.enabled = false;
                // oid2.opacity = 0.0
                // oid2.readOnly = true
                textControl = false
                stateWarningRssi = true
                stateAlertRssi = true
                stateInterval = false
                displayTextColor = "gray"
            }
            receiveIpAddress.text = listTransmitter.get(currentTransmitterIndex).receive_ipaddress
            switch1.checked = listTransmitter.get(currentTransmitterIndex).receive_enable
            oid1.currentIndex = listTransmitter.get(currentTransmitterIndex).oid
            maxPower.text = listTransmitter.get(currentTransmitterIndex).maxWPower
            warningPower.text       = listTransmitter.get(currentTransmitterIndex).warningWPower
            alertPower.text       = listTransmitter.get(currentTransmitterIndex).alertWPower
            warningRssi.text = listTransmitter.get(currentTransmitterIndex).warningRssi
            alertRssi.text = listTransmitter.get(currentTransmitterIndex).alertRssi
            valAlertVSWR = listTransmitter.get(currentTransmitterIndex).alertVSWR
            valWarningVSWR = listTransmitter.get(currentTransmitterIndex).warningVSWR
            valInterval = listTransmitter.get(currentTransmitterIndex).interval
            console.log("myOIDModel",myOIDModel[oidSelect]," oidSelect",oidSelect)
        }
    }


    Connections {
      id: txConn
      // ป้องกัน target เป็น undefined ตอนเริ่มต้น และตัดการเชื่อมต่ออัตโนมัติเมื่อเป็น null
      target: window || null
      enabled: !!window
      ignoreUnknownSignals: true

      function onTransmitterModelUpdated(txId) {
        if (txId === currentTxIDsettingup) {
          refreshTransmitterForm();
        }
      }
    }

    function refreshTransmitterForm() {
        var row = checkCurrentTransmitterList(currentTxIDsettingup)
        if (row < 0) return
        var tx = listTransmitter.get(row)

        transmitterName.text      = tx.name || ""
        transmitterIpAddress.text = tx.ipaddress || ""
        maxPower.text             = String(tx.maxWPower ?? "")
        warningPower.text         = String(tx.warningWPower ?? "")
        alertPower.text           = String(tx.alertWPower ?? "")

        warningRssi.text          = String(tx.warningRssi ?? "")
        alertRssi.text            = String(tx.alertRssi ?? "")
        warningVSWR.value         = Number(tx.warningVSWR ?? 1.00)
        alertVSWR.value           = Number(tx.alertVSWR ?? 1.00)

        transmitterFrequency.text = (tx.freq !== undefined) ? String(Math.round(tx.freq)) : ""
        receiveIpAddress.text     = tx.receive_ipaddress || ""
        switch1.checked           = !!tx.receive_enable
        oid1.currentIndex         = Number(tx.oid || 0)
        sliderInterval.value      = Number(tx.interval || 1)

        warningVSWRText.text      = "Warning VSWR " + warningVSWR.value.toFixed(2)
        alertVSWRText.text        = "Alert VSWR "   + alertVSWR.value.toFixed(2)
        intervalReceive.text      = "Interval "     + sliderInterval.value + " (s)"
    }


    function verifyTransmitterIPAddress(){
        if((transmitterIpAddress.text == "000.000.000.000")||(transmitterIpAddress.text == "")){
            transmitterIpAddress.focus = true
            return false
        }
        else{
            //            transmitterIpAddress.text
        }

        return true
    }

    function verifyTransmitterAlertMaxPower(){
        if(alertPower.text == ""){
            alertPower.text = "50"
            return true
        }
        else{
            var maxWattPower = alertPower.text*1
            if ((maxWattPower < 1) || (maxWattPower > 1000)){
                alertPower.focus = true
                return false
            }
        }
        return true
    }

    function verifyTransmitterWarningMaxPower(){
        if(warningPower.text == ""){
            warningPower.text = "50"
            return true
        }
        else{
            var maxWattPower = warningPower.text*1
            if ((maxWattPower < 1) || (maxWattPower > 1000)){
                warningPower.focus = true
                return false
            }
        }
        return true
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
                font.pointSize: 12
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Button {
                text: "Try again"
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
        //        dragMargin: 0
        //        edge: Qt.TopEdge
        Material.background:  "#00000000"
        RemoveItemDialog{
            anchors.fill: parent
            title: "Remove Power Sensor!"
            abort.onClicked: {
                removeTransmitterDialog.close()
            }
            accepted.onClicked: {
                qmlCommand("{\"menuID\":\"removeTransmitter\", \"id\":"+ currentTxIDsettingup +"}")
                removeTransmitterDialog.close()
                currentTxIDsettingup = 0
                transmitterData = ""
                transmitterName.text = ""
                transmitterName.placeholderText = "Power Sensor Name"
                transmitterIpAddress.text = ""
                transmitterIpAddress.placeholderText = "000.000.000.000"
                maxPower.text = ""
                maxPower.placeholderText = "Power Sensor Power Max (Watt)"
                transmitterID = currentTxIDsettingup
                transmitterFrequency.text = ""
                transmitterFrequency.placeholderText = "Frequency (Hz)"
                oid1.enabled = true
                oidSelect = -1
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
                TransmitterListButton {
                    height: (gridView.height/row)*0.95
                    width: (gridView.width/column)*0.95
                    anchors.centerIn: parent
                    iconName: name
                    buttonID: index
                    ipAddress: ipaddress
                    alertWattPower:alertWPower
                    warningWattPower:warningWPower
                    frequency: freq
                    backButtonImage.source: source
                    setfocus: buttonID==currentTxIDsettingup
                    button.onClicked: {
                        currentTxIDsettingup = buttonID
                        if (currentTxIDsettingup != 0){
                            transmitterName.text = iconName
                            transmitterIpAddress.text = ipAddress
                            warningPower.text = warningWattPower
                            alertPower.text = alertWattPower
                            transmitterID = currentTxIDsettingup
                            transmitterFrequency.text = (frequency*1).toFixed(0)
                            oidSelect = -1
                        }
                        else
                        {
                            transmitterName.text = ""
                            transmitterIpAddress.text = ""
                            warningPower.text = ""
                            alertPower.text = ""
                            transmitterID = currentTxIDsettingup
                            transmitterFrequency.text = ""
                            oidSelect = -1
                        }
                    }
                }
            }
            model: listTransmitter
        }
    }

    Rectangle {
        id: rectangle1
        width: parent.width*0.7
        height: parent.height*1.7
        color: "#cc26282b"
        anchors.right: parent.right

        ScrollView {
            id: scrollView
            anchors.fill: parent


            ColumnLayout {
                id: columnLayout4
                x: 10
                anchors.top: parent.top
                Text {
                    id: element
                    color: "#ccffffff"
                    text: "New Power Sensor"
                    font.pixelSize: 24
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.bold: true
                    Layout.preferredHeight: 50
                    Layout.fillWidth: true
                }

                RowLayout {
                    id: rowLayout1
                    x: 0
                    y: 78
                    ColumnLayout {
                        id: columnLayout
                        spacing: 10
                        Text {
                            color: "#ccffffff"
                            text: qsTr("Name")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("Frequency")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("IPv4 Address")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("Warning Power")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            id: warningRSSIText
                            color: "#ccffffff"
                            text: qsTr("Warning RSSI (dB)")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            id: warningVSWRText
                            color: "#ccffffff"
                            text: qsTr("Warning VSWR 1.00")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignRight
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        Layout.alignment: Qt.AlignRight | Qt.AlignTop
                    }

                    ColumnLayout {
                        id: columnLayout1
                        TextField {
                            id: transmitterName
                            opacity: 0.8
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            placeholderText: "Power Sensor Name"
                            onAccepted: { transmitterType.popup.visible = true }
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        TextField {
                            id: transmitterFrequency
                            opacity: 0.8
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            placeholderText: "Frequency (Hz)"
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        TextField {
                            id: transmitterIpAddress
                            opacity: 0.8
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            validator: RegExpValidator {
                            }
                            placeholderText: "000.000.000.000"
                            onAccepted: { transmitterSIPPort.focus = true }
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        TextField {
                            id: warningPower
                            opacity: 0.8
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            placeholderText: "Transmitter Power Max (Watt)"
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }



                        TextField {
                            id: warningRssi
                            opacity: 0.8
                            readOnly: stateWarningRssi
                            color: displayTextColor
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            placeholderText: "Receive RSSI Warning"
                            inputMethodHints: Qt.ImhFormattedNumbersOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        Slider {
                            id: warningVSWR
                            value: stateWarningRssi
                            stepSize: 0.1
                            onValueChanged: {
                                // console.log("Slider value changed:", value)
                                // หรือเรียกฟังก์ชันอื่นได้ เช่น updateDisplay(value)
                                warningVSWRText.text = "Warning VSWR "+ warningVSWR.value.toFixed(2)
                            }
                            enabled: stateInterval
                            bottomPadding: -6
                            Layout.fillWidth: true
                            to: 2.00
                            from: 1.10
                        }



                        TextField {
                            id: maxVSWROri
                            opacity: 0.8
                            visible: false
                            placeholderText: "Power Sensor VSWR Max"
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }




                        ToolButton {
                            id: backToTransmitterConf
                            x: 0
                            y: 220
                            opacity: 0.8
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
                            id: removeTransmitter
                            opacity: 0.8
                            visible: transmitterID != 0
                            onClicked: { removeTransmitterDialog.open() }
                            contentItem: Rectangle {
                                color: "#cc26282b"
                                radius: height*0.05
                                anchors.fill: parent
                                Label {
                                    text: qsTr("REMOVE")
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

                    ColumnLayout {
                        id: columnLayout3
                        TextField {
                            id: receiveIpAddress
                            opacity: 0.8
                            visible: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            validator: RegExpValidator {
                            }
                            placeholderText: "000.000.000.000"
                            // onAccepted: { transmitterSIPPort.focus = true }
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                            readOnly: true
                        }

                        ComboBox {
                            id: oid1
                            font.bold: false
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            model: listOidCommand
                            textRole: "name"
                            currentIndex: 0

                            // พื้นหลังของ ComboBox
                            background: Rectangle {
                                radius: 6
                                color: "#262626"
                                border.color: "#404040"
                                border.width: 1
                            }

                            // ลูกศรบอกว่าเลื่อนได้/กดได้
                            indicator: Text {
                                text: "\u2195"        // ↕
                                color: "#B3B3B3"
                                font.pixelSize: 14
                                anchors.right: parent.right
                                anchors.rightMargin: 8
                                anchors.verticalCenter: parent.verticalCenter
                            }

                            // แถวที่แสดงเมื่อปิด popup
                            contentItem: Text {
                                text: oid1.displayText
                                color: switch1.checked ? "#E6E6E6" : "#6E6E6E"   // ← ถ้า disabled ให้เป็นเทาเข้ม
                                font.pixelSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                elide: Text.ElideRight
                            }


                            // รายการใน popup (ให้โทนตรงกัน + ตัวเลือกที่เลือก = ตัวอักษรขาว)
                            delegate: ItemDelegate {
                                id: opt
                                width: parent.width

                                // กำหนดสถานะเลือกไว้ใช้ซ้ำ
                                readonly property bool selected: (index === oid1.currentIndex)

                                background: Rectangle {
                                    anchors.fill: parent
                                    color: opt.down    ? "#FF262626"
                                         : opt.hovered ? "#CC262626"
                                         : "#79262626"
                                }

                                contentItem: Row {
                                    spacing: 5
                                    anchors.verticalCenter: parent.verticalCenter

                                    Image {
                                        source: model.source
                                        width: 30; height: 30
                                        fillMode: Image.PreserveAspectFit
                                    }
                                    Text {
                                        text: model.name
                                        // ถ้าเป็นตัวที่เลือกอยู่ = ขาวล้วน, ถ้าเพียง hover = ขาวหม่น, อื่น ๆ = เทา
                                        color: opt.selected ? "#FFFFFF"
                                              : opt.hovered ? "#E6E6E6"
                                              : "#B3B3B3"
                                        font.pixelSize: 16
                                        verticalAlignment: Text.AlignVCenter
                                        elide: Text.ElideRight
                                    }
                                }

                                onClicked: oid1.currentIndex = index
                            }


                            // ขนาด popup (เหมือนเดิม) + พื้นหลังให้เข้าชุด
                            popup.height: Math.min(6, listOidCommand.count) * 50
                            popup.background: Rectangle {
                                radius: 6
                                color: "#262626"
                                border.color: "#404040"
                                border.width: 1
                            }

                            onCurrentIndexChanged: {
                                var item = listOidCommand.get(currentIndex)
                                console.log("Selected:", item.name, item.freq, item.rssi)
                                console.log("currentIndex", currentIndex)
                            }
                        }



                        // ComboBox {
                        //     id: oid1
                        //     currentIndex: oidSelect  // เลือกรายการที่ index = 2
                        //     opacity: 0.8
                        //     Layout.fillWidth: true
                        //     enabled: false
                        //     editable: false  // ✅ ปิดการพิมพ์ ให้เลือกได้อย่างเดียว
                        //     model: myOIDModel
                        //     font.pointSize: 16
                        //     // width: 200          // ✅ กำหนดขนาดแน่นอน
                        //     // height: 50          // ✅
                        //     popup.height: (16 + 8) * 10
                        //     popup.width: 300     // ปรับความกว้าง dropdown
                        //     onActivated: {
                        //         console.log("ComboBox Selected Index:", index);
                        //         console.log("ComboBox Selected Value:", currentText);
                        //         if(currentText === "manual"){
                        //             oid2.text = ""
                        //             oid2.opacity = 0.8
                        //             oid2.readOnly = false
                        //             textControl = true
                        //             console.log("oid2.opacity:",oid2.opacity,
                        //                         " oid2.readOnly:",oid2.readOnly,
                        //                         " textControl:",textControl)
                        //         }
                        //         else{
                        //             oid2.text = ""
                        //             oid2.opacity = 0.0
                        //             oid2.readOnly = true
                        //             textControl = false
                        //             console.log("oid2.opacity:",oid2.opacity,
                        //                         " oid2.readOnly:",oid2.readOnly,
                        //                         " textControl:",textControl)
                        //         }

                        //         // transmitterSIPPort.focus = true;  // ต้องแน่ใจว่า transmitterSIPPort มีอยู่จริง
                        //     }
                        // }



                        Slider {
                            id: sliderInterval
                            x: 0
                            y: 184
                            value: valInterval
                            enabled: stateInterval
                            visible: false
                            bottomPadding: -6
                            stepSize: 1
                            Layout.fillWidth: true
                            to: 5
                            from: 1
                            onValueChanged: {
                                // console.log("Slider value changed:", value)
                                // หรือเรียกฟังก์ชันอื่นได้ เช่น updateDisplay(value)
                                intervalReceive.text = "Interval "+ sliderInterval.value + " (s)"
                            }
                        }

                        TextField {
                            id: maxPower
                            opacity: 0.8
                            visible: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            validator: RegExpValidator {
                            }
                            placeholderText: "50"
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        TextField {
                            id: alertPower
                            opacity: 0.8
                            visible: true
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            validator: RegExpValidator { }
                            placeholderText: "40"
                            inputMethodHints: Qt.ImhDigitsOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }

                        // 🔹 Slider จริง





                        TextField {
                            id: alertRssi
                            opacity: 0.8
                            visible: true
                            color: displayTextColor
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignBottom
                            validator: RegExpValidator {
                            }
                            readOnly: stateAlertRssi
                            placeholderText: "-90"
                            inputMethodHints: Qt.ImhFormattedNumbersOnly
                            font.pointSize: 16
                            Layout.preferredWidth: 200
                            Layout.preferredHeight: 50
                            Layout.fillWidth: true
                        }


                        Slider {
                            id: alertVSWR
                            x: 0
                            y: 184
                            value: valAlertVSWR
                            stepSize: 0.1
                            onValueChanged: {
                                // console.log("Slider value changed:", value)
                                // หรือเรียกฟังก์ชันอื่นได้ เช่น updateDisplay(value)
                                alertVSWRText.text = "Alert VSWR "+ alertVSWR.value.toFixed(2)
                            }
                            enabled: stateInterval
                            bottomPadding: -6
                            Layout.fillWidth: true
                            to: 2.00
                            from: 1.10
                        }


                        ToolButton {
                            id: buttonSaveTransmitter
                            opacity: 0.8

                            // ผู้ช่วยกันพัง
                            function num(v, def){ v = parseFloat(v); return isNaN(v) ? def : v }
                            function safeGet(model, idx){
                                return (model && typeof model.get === "function" &&
                                        idx >= 0 && idx < model.count) ? model.get(idx) : null
                            }

                            onClicked: {
                                try {
                                    if (transmitterFrequency.text === "") transmitterFrequency.text = "0"
                                    if (transmitterName.text === "") { transmitterName.focus = true; return }

                                    if (!verifyTransmitterIPAddress()) return
                                    if (!(verifyTransmitterAlertMaxPower() && verifyTransmitterWarningMaxPower())) return

                                    var menuID = (transmitterID == 0) ? "addTransmitter" : "updateTransmitter"

                                    // เก็บสถานะก่อนรีเซ็ต (กัน dropdown ใช้ต่อไม่ได้)
                                    const wasRxEnabled  = !!switch1.checked
                                    const savedOidIndex = Math.max(0, oid1.currentIndex)

                                    // ตรวจฝั่ง RX เฉพาะตอน update
                                    if (menuID === "updateTransmitter" && wasRxEnabled) {
                                        if (!receiveIpAddress.text) { showAlert("SNMP IP Address is Invalid!"); return }
                                        if (!(listOidCommand && listOidCommand.count > 0 && savedOidIndex > 0)) {
                                            showAlert("OID SNMP is Invalid!"); return
                                        }
                                    } else {
                                        // ตอน add: เปิด RX ถ้ามี IP รับ
                                        switch1.checked = !!receiveIpAddress.text
                                    }

                                    // ดึง OID ให้ปลอดภัย (อาจว่าง/หลุดช่วงได้)
                                    var oidIdx = Math.max(0, oid1.currentIndex)
                                    var oidItem = safeGet(listOidCommand, oidIdx)
                                    // ถ้า model ว่าง ให้บันทึกเป็น 0 แทน
                                    if (!oidItem && switch1.checked) {
                                        // ถ้าเปิดรับ RX แต่ไม่มี OID ให้เตือน
                                        showAlert("OID SNMP is Invalid!"); return
                                    }

                                    var payload = {
                                        menuID: menuID,
                                        transmitterID: parseInt(transmitterID),
                                        name: transmitterName.text,
                                        ipaddress: transmitterIpAddress.text,
                                        maxPower: num(maxPower.text, 0),
                                        warningFwdPowerWatt: num(warningPower.text, 0),
                                        warningVSWR: num(warningVSWR.value, 1.0),
                                        warningRssi: num(warningRssi.text, -90),
                                        alertFwdPowerWatt: num(alertPower.text, 0),
                                        alertVSWR: num(alertVSWR.value, 1.0),
                                        alertRssi: num(alertRssi.text, -90),
                                        frequency: num(transmitterFrequency.text, 0),
                                        receive_ipaddress: receiveIpAddress.text || "",
                                        oid: (listOidCommand && listOidCommand.count > 0) ? oidIdx : 0,
                                        interval: num(sliderInterval.value, 1),
                                        receive_enable: !!switch1.checked
                                    }

                                    transmitterData = JSON.stringify(payload)
                                    console.log("transmitterData::", transmitterData)
                                    qmlCommand(transmitterData)

                                    // ---- รีเซ็ตฟอร์มเฉพาะ 'add' เพื่อไม่ปิดคอนโทรลตอน update ----
                                    if (menuID === "addTransmitter") {
                                        currentTxIDsettingup = 0
                                        transmitterID = 0

                                        transmitterName.text = ""
                                        transmitterName.placeholderText = "Power Sensor Name"
                                        transmitterIpAddress.text = ""
                                        transmitterIpAddress.placeholderText = "000.000.000.000"

                                        maxPower.text = ""
                                        maxPower.placeholderText = "Power Sensor Power Max (Watt)"
                                        alertPower.text = ""
                                        alertPower.placeholderText = "Power Sensor Power Max (Watt)"
                                        warningPower.text = ""
                                        warningPower.placeholderText = "Power Sensor Power Max (Watt)"

                                        alertVSWR.value = 1.0
                                        warningVSWR.value = 1.0
                                        alertRssi.text = ""
                                        alertRssi.placeholderText = "-90"
                                        warningRssi.text = ""
                                        warningRssi.placeholderText = "-90"

                                        transmitterFrequency.text = ""
                                        transmitterFrequency.placeholderText = "Frequency (Hz)"

                                        // คืนสถานะ RX/oid ให้เหมือนก่อนกดเผื่อผู้ใช้เลือกต่อ
                                        switch1.checked = wasRxEnabled
                                        if (listOidCommand && listOidCommand.count > 0)
                                            oid1.currentIndex = Math.min(savedOidIndex, listOidCommand.count - 1)

                                    } else {
                                        // update: คงสถานะเดิม, ไม่รีเซ็ตเป็น "ใหม่"
                                        switch1.checked = wasRxEnabled
                                        if (listOidCommand && listOidCommand.count > 0)
                                            oid1.currentIndex = Math.min(savedOidIndex, listOidCommand.count - 1)
                                    }

                                    transmitterData = ""
                                    listView.currentIndex -= 1
                                    console.log("Save: Finish")
                                } catch (e) {
                                    console.log("Save error:", e)
                                    if (typeof showAlert === "function")
                                        showAlert("Save failed: " + e)
                                }
                            }

                            contentItem: Rectangle {
                                id: rectangle5
                                color: "#cc26282b"
                                radius: height * 0.05
                                anchors.fill: parent
                                Label {
                                    text: qsTr("Save")
                                    anchors.verticalCenter: parent.verticalCenter
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    font.pointSize: 16
                                    font.capitalization: Font.AllUppercase
                                }
                            }
                            Layout.preferredWidth: 80
                            Layout.preferredHeight: 55
                            Layout.fillWidth: true
                            Layout.fillHeight: false
                        }


                        Switch {
                            id: switch1
                            text: qsTr("Receive")
                            visible: swtichControl
                            spacing: 80
                            font.pointSize: 16
                            Layout.fillHeight: false
                            onCheckedChanged:{
                                if(switch1.checked == true){
                                    // console.log("switch1 true");
                                    receiveIpAddress.readOnly = false
                                    // snmpFrequency.readOnly = false
                                    oid1.enabled = true
                                    stateInterval = true
                                    stateWarningRssi = false
                                    stateAlertRssi = false
                                    displayTextColor = "white"
                                    if(oid1.currentText == "manual"){
                                        textControl = true
                                        // oid2.opacity = 0.8
                                        // oid2.readOnly = false
                                    }
                                    else{
                                        textControl = false
                                        // oid2.opacity = 0.0
                                        // oid2.readOnly = true
                                    }
                                }
                                else{
                                    stateInterval = false
                                    stateAlertRssi = true
                                    stateWarningRssi = true
                                    displayTextColor = "gray"
                                    // console.log("switch1 false");
                                    receiveIpAddress.readOnly = true
                                    // snmpFrequency.readOnly = true
                                    oid1.enabled = false
                                    textControl = false
                                    // oid2.opacity = 0.0
                                    // oid2.readOnly = true
                                }
                            }
                        }

                    }

                    ColumnLayout {
                        id: columnLayout2
                        spacing: 10
                        Text {
                            color: "#ccffffff"
                            text: qsTr("Receiver Address")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("Receiver Name")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            id: intervalReceive
                            visible: false
                            color: "#ccffffff"
                            text: qsTr("Interval 1 (s)")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("Max Power")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }

                        Text {
                            color: "#ccffffff"
                            text: qsTr("Alert Power")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }



                        Text {
                            color: "#ccffffff"
                            text: qsTr("Alert RSSI (dB)")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }


                        Text {
                            id: alertVSWRText
                            color: "#ccffffff"
                            text: qsTr("Alert VSWR 1.00")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                        }



                        Text {
                            id: otherOID
                            color: "#ccffffff"
                            text: qsTr("Manual OID")
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                            Layout.preferredHeight: 50
                            visible: textControl
                        }



                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        Layout.alignment: Qt.AlignRight | Qt.AlignTop





                    }
                }
            }

        }
    }

}



























