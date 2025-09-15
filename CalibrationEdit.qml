import QtQuick 2.7
import QtQuick.Controls 2.1
import QtCharts 2.2
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQml 2.7
import QtQuick.Window 2.2
import QtQuick.Layouts 1.0
import QtGraphicalEffects 1.0

Item {
    id: dashboard
    property real row: 8
    property real column: 1
    property real row2: 4
    property real data01: 0
    property real data02: 0

    property real minydata: 0
    property string xdata: "2016-09-09 00:01:00"
    property int plotwidth: dashboard.width
    property int plotheight: dashboard.height
    property string filename: "filename"
    property string title: ""
    property string xLabel: "Time"
    property string yLabel: "Watt"
    property real txCurrentActive: currentDashboard
    property bool doubleLine: false
    property string labelformat: "%.0f"
    property bool clearChart: false
    property var calLowVoltage: listTx.get(currentTransmitterIndex).calLowVoltage
    property var calHighVoltage: listTx.get(currentTransmitterIndex).calHighVoltage
    property var calLowPower: listTx.get(currentTransmitterIndex).calLowPower
    property var calHighPower: listTx.get(currentTransmitterIndex).calHighPower
    property var calRwdOffset: listTx.get(currentTransmitterIndex).calRwdOffset

    property var currentTransmitterIndex : checkCurrentRadioList(currentDashboard)
    Settings {
        id: settings
        property string style: "Material"
    }

    onCurrentTransmitterIndexChanged:
    {
        calLowVoltage = listTx.get(currentTransmitterIndex).calLowVoltage
        calHighVoltage = listTx.get(currentTransmitterIndex).calHighVoltage
        calLowPower = listTx.get(currentTransmitterIndex).calLowPower
        calHighPower = listTx.get(currentTransmitterIndex).calHighPower
        calRwdOffset = listTx.get(currentTransmitterIndex).calRwdOffset
    }


    Rectangle
    {
        id: rectangle
        width: parent.width*0.3
        color: "#33ffffff"
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 0
        GridView {
            id: gridView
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
                DashboardListButton {
                    height: (gridView.height/row)*0.95
                    width: (gridView.width/column)*0.95
                    anchors.centerIn: parent
                    iconName: stationName
                    buttonID: txIndex
                    maxWattPower:maxFwdPowerWatt
                    freq: frequency
                    backButtonImage.source: "images/radioIcon.png"
                    setfocus: buttonID==currentTxIDDashboard
                    button.onClicked:
                    {
                        currentTxIDDashboard = buttonID
                        currentDashboard = buttonID
                    }

                }
            }
            model: listTx
        }
    }
    ColumnLayout {
        anchors.rightMargin: 10
        anchors.leftMargin: parent.width*0.3
        anchors.bottomMargin: 10
        spacing: 10
        anchors.topMargin: 10
        anchors.fill: parent
    }


    Rectangle {
        id: rectangle1
        color: "#00000000"
        radius: 5
        anchors.top: parent.top
        anchors.topMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: (parent.width*0.3)+5
        anchors.right: parent.right
        anchors.rightMargin: 10
        height: (parent.height*0.4)-15


        RowLayout {
            x: 0
            y: 0
            spacing: 5

            RFMonItem
            {
                id: rfFMonItem
                Layout.preferredHeight: rectangle1.height
                Layout.preferredWidth: (rectangle1.width-5)/2
                _connectionStatus : listTx.get(currentTransmitterIndex).connectionStatus
                _frequency : 0
                _fwdPowerDB : listTx.get(currentTransmitterIndex).fwdPowerDB
                _fwdPowerWatt : listTx.get(currentTransmitterIndex).fwdPowerWatt
                _maxFwdPowerDB : listTx.get(currentTransmitterIndex).maxFwdPowerDB
                _maxFwdPowerWatt : listTx.get(currentTransmitterIndex).maxFwdPowerWatt
                _maxRwdPowerDB : listTx.get(currentTransmitterIndex).maxRwdPowerDB
                _maxRwdPowerWatt : listTx.get(currentTransmitterIndex).maxRwdPowerWatt
                _rwdPowerDB : listTx.get(currentTransmitterIndex).rwdPowerDB
                _rwdPowerWatt : listTx.get(currentTransmitterIndex).rwdPowerWatt
                _stationName : "RF Power"
                _vswr : listTx.get(currentTransmitterIndex).vswr
                _radioVisible: false

            }
            VoltageMonItem
            {
                id: voltageMonItem
                Layout.preferredHeight: rectangle1.height
                Layout.preferredWidth: (rectangle1.width-5)/2
                _connectionStatus : listTx.get(currentTransmitterIndex).connectionStatus
                _frequency : 0
                _fwdPowerVoltage : listTx.get(currentTransmitterIndex).fwdVoltage
                _rwdPowerVoltage : listTx.get(currentTransmitterIndex).rwdVoltage
                _stationName : "Voltage"

            }
        }
    }




    Rectangle {
        id: rectangle2
        y: (parent.height*0.4)+ 10
        height: (parent.height*0.6) - 10
        color: "#00ffffff"
        anchors.left: parent.left
        anchors.leftMargin: (parent.width*0.3)+5
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10

        GridLayout {
            anchors.top: parent.top
            anchors.topMargin: 0
            anchors.left: parent.left
            anchors.leftMargin: 0
            anchors.right: parent.right
            anchors.rightMargin: 0
            rows: 3
            columns: 2

            Rectangle {
                id: rectangle4
                color: "#6626282b"
                radius: height*0.05
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                border.width: 0

                RowLayout {
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    anchors.fill: parent
                    Label {
                        id: label1
                        text: qsTr("Low Power")
                        font.family: uiFamily
                        font.pointSize: 12
                        Layout.preferredWidth: 100
                        verticalAlignment: Text.AlignVCenter
                    }

                    TextField {
                        id: lowPower
                        placeholderText: "Power (W)"
                        font.family: uiFamily
                        font.pointSize: 14
                        inputMethodHints: Qt.ImhDigitsOnly
                        text: (calLowPower*1).toFixed(1)
                        Layout.fillWidth: true
                        validator: RegExpValidator {
                            regExp: /^[-+]?\d+\.\d+/
                        }
                        opacity: 0.8
                    }
                }
            }

            Rectangle {
                id: rectangle3
                width: rfFMonItem.width
                color: "#6626282b"
                radius: height*0.05
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                border.width: 0

                RowLayout {
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    anchors.fill: parent


                    Label {
                        id: label
                        text: qsTr("High Power")
                        font.family: uiFamily
                        font.pointSize: 12
                        Layout.preferredWidth: 100
                        verticalAlignment: Text.AlignVCenter
                    }
                    TextField {
                        id: highPower
                        text: (calHighPower*1).toFixed(1)
                        font.family: uiFamily
                        Layout.preferredHeight: -1
                        validator: RegExpValidator {
                            regExp: /^[-+]?\d+\.\d+/
                        }
                        inputMethodHints: Qt.ImhDigitsOnly
                        placeholderText: "Power (W)"
                        font.pointSize: 14
                        Layout.fillWidth: true
                        opacity: 0.8
                    }
                }
            }



            Rectangle {
                id: rectangle6
                width: rfFMonItem.width
                color: "#6626282b"
                radius: height*0.05
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                border.width: 0
                RowLayout {
                    spacing: 10
                    anchors.leftMargin: 10
                    anchors.fill: parent
                    Label {
                        id: label4
                        text: qsTr("Load V-Low")
                        font.family: uiFamily
                        font.pointSize: 12
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredWidth: 100
                    }

                    TextField {
                        id: lowPowerV
                        text: (calLowVoltage*1).toFixed(3)
                        font.family: uiFamily
                        Layout.preferredHeight: -1
                        Layout.fillWidth: true
                        placeholderText: "V Low (V)"
                        font.pointSize: 14
                        inputMethodHints: Qt.ImhDigitsOnly
                        validator: RegExpValidator {
                            regExp: /^[-+]?\d+\.\d+/
                        }
                        opacity: 0.8
                    }

                    ToolButton {
                        font.pointSize: 12
                        Layout.preferredWidth: 75
                        contentItem: Rectangle {
                            anchors.fill: parent
                            color: "#6626282b"
                            radius: height*0.05
                            Label {
                                id: label5
                                text: qsTr("LOAD")
                                font.family: uiFamily
                                verticalAlignment: Text.AlignVCenter
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }

                        opacity: 0.8
                        onClicked: {
                            calLowVoltage = voltageMonItem._fwdPowerVoltage
                        }
                    }

                }
            }

            Rectangle {
                id: rectangle5
                width: rfFMonItem.width
                color: "#6626282b"
                radius: height*0.05
                Layout.fillWidth: true
                Layout.preferredHeight: 60
                border.width: 0
                RowLayout {
                    spacing: 10
                    anchors.leftMargin: 10
                    anchors.rightMargin: 0
                    anchors.topMargin: 0
                    anchors.bottomMargin: 0
                    anchors.fill: parent
                    Label {
                        id: label2
                        text: qsTr("Load V-High")
                        font.family: uiFamily
                        font.pointSize: 12
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredWidth: 100
                    }
                    TextField {
                        id: highPowerV
                        text: (calHighVoltage*1).toFixed(3)
                        Layout.preferredHeight: -1
                        placeholderText: "V High (V)"
                        font.family: uiFamily
                        font.pointSize: 14
                        inputMethodHints: Qt.ImhDigitsOnly
                        Layout.fillWidth: true
                        validator: RegExpValidator {
                            regExp: /^[-+]?\d+\.\d+/
                        }
                        opacity: 0.8
                    }

                    ToolButton {
                        font.pointSize: 12
                        Layout.preferredWidth: 75
                        contentItem: Rectangle {
                            color: "#6626282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                id: label6
                                text: qsTr("LOAD")
                                font.family: uiFamily
                                verticalAlignment: Text.AlignVCenter
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        onClicked: {
                            calHighVoltage = voltageMonItem._fwdPowerVoltage
                        }
                        opacity: 0.8
                    }
                }
            }

            Rectangle {
                id: rectangle7
                width: rfFMonItem.width
                color: "#0026282b"
                radius: height*0.05
                border.width: 0
                Layout.preferredHeight: 50
                Layout.fillWidth: true
            }

            Rectangle {
                id: rectangle8
                width: rfFMonItem.width
                color: "#6626282b"
                radius: height*0.05
                border.width: 0
                Layout.preferredHeight: 60
                Layout.fillWidth: true
                RowLayout {
                    spacing: 10
                    anchors.fill: parent

                    ToolButton {
                        font.pointSize: 12
                        Layout.preferredWidth: 75
                        contentItem: Rectangle {
                            color: "#6626282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                id: label12
                                color: "#99ffffff"
                                text: qsTr("-")
                                font.family: uiFamily
                                font.pointSize: 18
                                font.bold: true
                                verticalAlignment: Text.AlignVCenter
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        opacity: 0.8
                        onPressed:{
                            calRwdOffset -= 0.1
                        }
                        onPressAndHold: {
                            pressAndHoldTimer2.start();
                        }
                        onReleased: {
                            pressAndHoldTimer2.stop();
                        }

                        Timer {
                            id:  pressAndHoldTimer2
                            interval: 100
                            running: false
                            repeat: true
                            onTriggered: {
                                calRwdOffset -= 1.0
                            }
                        }
                    }

                    TextField {
                        id: offsetRWD
                        horizontalAlignment: Text.AlignHCenter
                        Layout.preferredHeight: -1
                        placeholderText: "RWD Offset"
                        font.family: uiFamily
                        text: (calRwdOffset*1).toFixed(2)
                        font.pointSize: 14
                        inputMethodHints: Qt.ImhFormattedNumbersOnly
                        Layout.fillWidth: true
                        validator: RegExpValidator {
                            regExp: /^[-+]?\d+\.\d+/
                        }
                        opacity: 0.8

                        onFocusChanged: {
                            console.log("onFocusChanged",focus)
                            if (focus){
                                rectangleInputPanel.anchors.horizontalCenterOffset = -100
                            }
                            else
                            {
                                rectangleInputPanel.anchors.horizontalCenterOffset = 0
                            }
                        }
                        onTextChanged: {
                            if (text == "NaN")
                            {
                                text = (calRwdOffset*1).toFixed(2)
                                console.log("NaN",text)
                            }
                        }
                    }

                    ToolButton {
                        font.pointSize: 12
                        Layout.preferredWidth: 75
                        contentItem: Rectangle {
                            color: "#6626282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                id: label11
                                color: "#99ffffff"
                                font.family: uiFamily
                                text: qsTr("+")
                                font.pointSize: 18
                                font.bold: true
                                verticalAlignment: Text.AlignVCenter
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                        opacity: 0.8
                        onPressed:{
                            calRwdOffset += 0.1
                        }
                        onPressAndHold: {
                            pressAndHoldTimer.start();
                        }
                        onReleased: {
                            pressAndHoldTimer.stop();
                        }

                        Timer {
                            id:  pressAndHoldTimer
                            interval: 100
                            running: false
                            repeat: true
                            onTriggered: {
                                calRwdOffset += 1.0
                            }
                        }
                    }

                }
            }
        }

        ToolButton {
            y: 1
            width: 100
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            font.pointSize: 12
            Layout.preferredWidth: 75
            contentItem: Rectangle {
                color: "#cc26282b"
                radius: height*0.05
                anchors.fill: parent
                Label {
                    id: label7
                    color: "#ccffffff"
                    text: qsTr("APPLY")
                    font.family: uiFamily
                    font.pointSize: 14
                    anchors.bottomMargin: 10
                    anchors.topMargin: 10
                    verticalAlignment: Text.AlignVCenter
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignHCenter
                }
            }
            opacity: 0.8
            onClicked:
            {
                var cal_valid = true
                calLowPower = lowPower.text
                calHighPower = highPower.text
                calLowVoltage = lowPowerV.text
                calHighVoltage = highPowerV.text
                calRwdOffset = offsetRWD.text
                if((calLowPower > calHighPower) || (calLowPower === calHighPower)){
                    cal_valid = false
                    lowPower.focus = true
                }
                if((calLowVoltage > calHighVoltage) || (calLowVoltage === calHighVoltage)){
                    cal_valid = false
                    lowPowerV.focus = true
                }
                if (calLowVoltage > 4.095){
                    cal_valid = false
                    lowPowerV.focus = true
                }
                if (calHighVoltage > 4.095){
                    cal_valid = false
                    highPowerV.focus = true
                }

                if(cal_valid){
                    updateCalPopup.open()
                }
                else
                {
                    console.log("cal valid = failed")
                }
            }
        }
    }
    Popup
    {
        id: updateCalPopup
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
            title: "Start calibration, Please confirm."
            abort.onClicked: {
                updateCalPopup.close()
            }
            accepted.onClicked: {
                console.log(calHighPower,calLowPower,calHighVoltage,calLowVoltage,calRwdOffset)
                qmlCommand("{\"menuID\":\"CalibrationEdit.ApplyCal\", \"transmitterID\":"+ txCurrentActive +", \"calLowPower\":"+ calLowPower +", \"calHighPower\":"+ calHighPower +", \"calLowVoltage\":"+ calLowVoltage +", \"calHighVoltage\":"+ calHighVoltage +", \"calRwdOffset\":"+ calRwdOffset +"}")
                updateCalPopup.close()
            }
        }
    }
}
























































