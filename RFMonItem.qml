import QtQuick 2.8
import Qt.labs.settings 1.0
import QtQuick.Controls 2.12
import QtQuick.Controls.Material 2.1
import QtQuick.Layouts 1.0
import QtQuick.Window 2.2
import QtLocation 5.8
import QtGraphicalEffects 1.0

Item {
    width: 1024
    height: 600

    // // ---- THEME: Carbon (แนะนำสุด: ดุดัน คอนทราสต์สูง) ----
    // property color cBg:     "#000000"
    // property color cPanel:  "#0B0B0B"   // พื้นหลัก
    // property color cElevated:"#121212"  // การ์ดยกชั้น/หัวแถบ
    // property color cText:   "#FFFFFF"
    // property color cSubtle: "#99FFFFFF" // ข้อความรอง
    // property color cMuted:  "#262626"   // เส้นแบ่ง/เส้นกริด
    // property color cBorder: "#FFFFFF"   // เส้นขอบสถานะ

    // ---- THEME: Ink (ดำล้วน + ใช้ alpha ขาวเพื่อสร้างแสง) ----
    property color cBg:     "#000000"
    property color cPanel:  "#0D0D0D"
    property color cElevated:"#1A1A1A"
    property color cText:   "#FFFFFF"
    property color cSubtle: "#B3FFFFFF"
    property color cMuted:  "#1F1F1F"
    property color cBorder: "#E6E6E6"   // หรือ "#66FFFFFF" ถ้าต้องการบางลง

    // // ---- THEME: Graphite (นุ่มตา แต่ยังโมโนโครม) ----
    // property color cBg:     "#000000"
    // property color cPanel:  "#111111"
    // property color cElevated:"#1C1C1C"
    // property color cText:   "#FFFFFF"
    // property color cSubtle: "#A6FFFFFF"
    // property color cMuted:  "#2E2E2E"
    // property color cBorder: "#FFFFFF"

    // ---- FONTS (Modern + Aggressive) ----
    property string fontHeadlineFamily: uiFamily // "Kanit Black, Kanit, IBM Plex Sans Thai, Noto Sans Thai, Tahoma, Sans-Serif"
    property string fontBodyFamily:     uiFamily // "IBM Plex Sans Thai, Noto Sans Thai, Prompt, Tahoma, Sans-Serif"
    property string fontNumericFamily:  uiFamily // "Chakra Petch, JetBrains Mono, Roboto Mono, Prompt, Noto Sans Thai, Tahoma, Monospace"

    // ---- Material theme ----
    Material.theme: Material.Dark
    Material.accent: cText
    Material.primary: cBg

    // ---- Utilities ----
    function sanitizeDbm(v) {
        v = Number(v);
        if (!isFinite(v)) return 0;
        return Math.abs(v) > 150 ? 0 : v;    // เกิน ±150 dBm ปัดเป็น 0
    }

    function updateTitle() {
        title.text = displayTitle
    }

    // ---- ของเดิม (คงโครงสร้างและ API) ----
    property string colorPink : "#E91E63" // legacy (ไม่ใช้)
    property alias _setRFPWRH: _setRFPWRH
    property alias _setRFPWRL2: _setRFPWRL2
    property alias _setRFPWRL1: _setRFPWRL1
    property alias comboBoxSqlLevel: comboBoxSqlLevel
    property alias setMEMCHInc: setMEMCHInc
    property alias setMEMCHDec: setMEMCHDec
    property string displayStationName: (_stationName !== undefined && _stationName !== null) ? String(_stationName) : ""
    property real displayFrequency: Number(_frequency)

    property string displayTitle: {
        var station = (displayStationName !== undefined && displayStationName !== null)
                      ? String(displayStationName) : ""
        var freq = Number(displayFrequency)
        if (!isFinite(freq) || freq <= 0)
            return station
        return station + " " + (freq / 1e6).toFixed(4) + " MHz"
    }
    property real listSize: 4
    property real _rssi: -130
    property real _radioTemp: 0
    property int _targetPower: 0
    property bool _radioConnected: true
    property bool _radioVisible: true
    property int _mchSEL: 0
    property int _sqlLevel: 0
    property string showUnit_dBm: ""
    property string showUnit_watt: ""

    property string _setRFPWR: ""
    property string _thermoText: ""
    property bool _busy: false
    property bool _txOn: false
    property string _ttyDev: ""

    property alias button: button
    property real _txIndex: 0
    property real _fwdPowerWatt: 10
    property real _fwdPowerDB: 0
    property real _rssiPower_mWatt: 0
    property real _rssiPower_dBm: -120
    property real _maxFwdPowerWatt: 50
    property real _maxFwdPowerDB: 0
    property real _rwdPowerWatt: 0
    property real _rwdPowerDB: 0
    property real _maxRwdPowerWatt: 50
    property real _maxRwdPowerDB: 0

    property real _warningRssi: 0
    property real _alertRssi: 0
    property real _warningVSWR: 0
    property real _alertVSWR: 0
    property real _warningPower: 0
    property real _alertPower: 0

    property real _vswr: 1
    property bool _connectionStatus: true
    property string _stationName: "Station Name"
    property real _frequency: 0
    property real _databaseId: 0

    property int setSqlLevel: _sqlLevel
    property string sqlLevelCmmd: ""
    property var numSqlLevel: _sqlLevel
    property string setMemChSel: ""
    property real currentMEMCH: _mchSEL
    property real setCurrentMEMCH: 0
    property string setTxOutputLevel: ""

    property bool _warningInterlock: false
    property bool _alertInterlock: false

    property bool _warningRssiInterlock: false
    property bool _alertRssiInterlock: false
    property bool _warningVSWRInterlock: false
    property bool _alertVSWRInterlock: false
    property bool _warningPowerInterlock: false
    property bool _alertPowerInterlock: false

    Connections {
      id: rfConn
      target: window || null
      enabled: !!window
      ignoreUnknownSignals: true
      function onRfMonitor(txId) {
        if (txId === currentTxIDsettingup) {
            console.log("onRfMonitor currentTxIDsettingup", currentTxIDsettingup)
          refreshOnRFMonitor();
        }
      }
    }

    function refreshOnRFMonitor() {
        // 1) ใช้ค่าจากพร็อพฯ ของ delegate เอง
        rssiBoxText.color  = (_alertRssiInterlock  || _warningRssiInterlock ) ? cText : cSubtle
        vswrBoxText.color  = (_alertVSWRInterlock  || _warningVSWRInterlock ) ? cText : cSubtle
        powerBoxText.color = (_alertPowerInterlock || _warningPowerInterlock) ? cText : cSubtle

        // default ใช้ค่าของ delegate ก่อน
        displayStationName = (_stationName !== undefined && _stationName !== null) ? String(_stationName) : ""
        displayFrequency   = Number(_frequency)

        // 2) ตั้ง threshold + override title จาก listTransmitter
        try {
            var hasWindow = (typeof window !== "undefined" && window)
            var canFind   = hasWindow && (typeof window.checkCurrentTransmitterList === "function")
            var idx       = canFind ? window.checkCurrentTransmitterList(window.currentTxIDsettingup) : -1

            if (typeof listTransmitter !== "undefined"
                && listTransmitter
                && typeof listTransmitter.count !== "undefined"
                && idx >= 0 && idx < listTransmitter.count) {

                var t = listTransmitter.get(idx)

                progress_fwd_power.strengthRed    = Number(t.alertWPower)
                progress_fwd_power.strengthYellow = Number(t.warningWPower)

                rssiProgressBar.strengthRed       = Number(t.alertRssi)
                rssiProgressBar.strengthYellow    = Number(t.warningRssi)

                vswrProgressBar.strengthRed       = Number(t.alertVSWR)
                vswrProgressBar.strengthYellow    = Number(t.warningVSWR)

                // ใช้ค่าจาก model ถ้ามี
                if (t.name !== undefined && t.name !== null && t.name !== "")
                    displayStationName = String(t.name)

                if (t.freq !== undefined && t.freq !== null && isFinite(Number(t.freq)))
                    displayFrequency = Number(t.freq)
            }
        } catch (e) {
            console.warn("refreshOnRFMonitor thresholds:", e)
        }

        // 3) อัปเดต title หลังได้ค่าครบแล้ว
        updateTitle()
    }

    on_MchSELChanged: currentMEMCH = _mchSEL
    onNumSqlLevelChanged: { comboBoxSqlLevel.currentIndex = numSqlLevel }

    onSqlLevelCmmdChanged: {
        if (sqlLevelCmmd != ""){
            var commandSETMSQLLV = '{"menuID":"SETMSQLLV","ttyDev":"'+_ttyDev+'","sqlLevelCmmd":"'+ sqlLevelCmmd +'"}'
            qmlCommand(commandSETMSQLLV)
        }
        sqlLevelCmmd = ""
    }
    onSetMemChSelChanged: {
        if(setMemChSel != ""){
            var commandMCHSEL = '{"menuID":"MCHSEL","ttyDev":"'+_ttyDev+'","setMemChSel":"'+ setMemChSel +'"}'
            qmlCommand(commandMCHSEL)
        }
        setMemChSel = ""
    }
    onSetTxOutputLevelChanged: {
        if(setTxOutputLevel != ""){
            var commandMCHRFPWR = '{"menuID":"MCHRFPWR","ttyDev":"'+_ttyDev+'","setTxOutputLevel":"'+ setTxOutputLevel +'"}'
            qmlCommand(commandMCHRFPWR)
        }
        setTxOutputLevel=""
    }

    Component.onCompleted: {
        displayStationName = (_stationName !== undefined && _stationName !== null) ? String(_stationName) : ""
        displayFrequency   = Number(_frequency)
        updateTitle()

        var currentTransmitterIndex = checkCurrentTransmitterList(currentTxIDsettingup)
        if(currentTransmitterIndex === 0){
            currentTransmitterIndex = 1
        }

        progress_fwd_power.strengthRed = listTransmitter.get(currentTransmitterIndex).alertWPower
        progress_fwd_power.strengthYellow = listTransmitter.get(currentTransmitterIndex).warningWPower

        rssiProgressBar.strengthRed = listTransmitter.get(currentTransmitterIndex).alertRssi
        rssiProgressBar.strengthYellow = listTransmitter.get(currentTransmitterIndex).warningRssi

        vswrProgressBar.strengthRed = listTransmitter.get(currentTransmitterIndex).alertVSWR
        vswrProgressBar.strengthYellow = listTransmitter.get(currentTransmitterIndex).warningVSWR
    }

    on_RssiChanged: {
        // console.log("currentTransmitterIndex:",currentTransmitterIndex)
        // console.log("progress_fwd_power.strengthRed:",progress_fwd_power.strengthRed)
        // console.log("progress_fwd_power.strengthYellow:",progress_fwd_power.strengthYellow)
        // console.log("rssiProgressBar.strengthRed:",rssiProgressBar.strengthRed)
        // console.log("rssiProgressBar.strengthYellow:",rssiProgressBar.strengthYellow)
        // console.log("vswrProgressBar.strengthRed:",vswrProgressBar.strengthRed)
        // console.log("vswrProgressBar.strengthYellow:",vswrProgressBar.strengthYellow)
        // console.log("rssi:",_rssi)
    }

    on_StationNameChanged: {
        displayStationName = (_stationName !== undefined && _stationName !== null) ? String(_stationName) : ""
        updateTitle()
    }

    on_FrequencyChanged: {
        displayFrequency = Number(_frequency)
        updateTitle()
    }

    DropShadow {
        id: dropShadow
        anchors.fill: rectangle
        horizontalOffset: 0
        verticalOffset: 0
        radius: rectangle.radius
        samples: 9
        color: "#000000"
        opacity: 0.5
        source: rectangle
    }

    ListModel {
        id: sqlModel
        ListElement { text: "Open";}
        ListElement { text: "1";}
        ListElement { text: "2";}
        ListElement { text: "3";}
        ListElement { text: "4";}
        ListElement { text: "5";}
        ListElement { text: "6";}
        ListElement { text: "7";}
        ListElement { text: "8";}
        ListElement { text: "9";}
    }

    Rectangle {
        id: rectangle
        color: "#666666"
        anchors.fill: parent
        radius: parent.height/50
        border.color: "#00808080"
        border.width: 0
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        // ช่วยให้เรนเดอร์ลื่น
        layer.enabled: true
        layer.smooth: true
        layer.mipmap: true

        ColumnLayout {
            anchors.rightMargin: 4
            anchors.leftMargin: 4
            anchors.topMargin: 10
            anchors.bottomMargin: 10
            anchors.fill: parent

            ToolButton {
                id: button
                Layout.fillHeight: true
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                z: 2
                contentItem: Text {
                    id: title
                    anchors.fill: parent
                    color: cText
                    text: _stationName
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    // font.family: fontHeadlineFamily
                    font.family: uiFamily
                    font.weight: Font.DemiBold
                    font.letterSpacing: 0.5
                    font.pixelSize: rectangle.height/12
                }
            }

            RowLayout {
                id: row1
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.fillWidth: true

                ColumnLayout {
                    id: fwd
                    spacing: 2
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    Text {
                        id: powerBoxText
                        color: cSubtle
                        text: qsTr("Forward Power")
                        Layout.preferredHeight: rectangle.height/20
                        verticalAlignment: Text.AlignBottom
                        Layout.fillWidth: true
                        horizontalAlignment: Text.AlignHCenter
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                        font.pixelSize: rectangle.height/20
                        // font.family: fontHeadlineFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.4
                    }

                    Text {
                        id: fwdPower
                        color: cText
                        text: watt ? (_fwdPowerWatt < 500 ? (_fwdPowerWatt*1).toFixed(2)  + showUnit_watt: (_fwdPowerWatt/1000).toFixed(2)+ "kW") : _fwdPowerDB.toFixed(2)  + showUnit_dBm
                        Layout.fillHeight: true
                        Layout.preferredHeight: rectangle.height/8
                        verticalAlignment: Text.AlignVCenter
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        font.pixelSize: rectangle.height/8
                        // font.family: fontNumericFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.8
                    }

                    MyProgress {
                        id: progress_fwd_power
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        Layout.preferredHeight: rectangle.height/40
                        colorStye: false
                        numcolorStye: 0
                        strengthRed: 0
                        strengthYellow: 0
                        arcEnd: _fwdPowerWatt
                    }
                }

                // ColumnLayout {
                //     id: rssiBlock
                //     spacing: 2
                //     Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                //     Layout.fillWidth: true
                //     visible: _radioConnected & _radioVisible
                //     Layout.fillHeight: true
                //     Text {
                //         id: element4
                //         color: cSubtle
                //         text: qsTr("RSSI")
                //         verticalAlignment: Text.AlignBottom
                //         Layout.preferredHeight: rectangle.height/20
                //         Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                //         font.pixelSize: rectangle.height/20
                //         horizontalAlignment: Text.AlignHCenter
                //         Layout.fillWidth: true
                //         font.family: fontHeadlineFamily
                //         font.weight: Font.DemiBold
                //         font.letterSpacing: 0.4
                //     }

                //     Text {
                //         id: _rssiVal
                //         color: cText
                //         text: sanitizeDbm(_rssiPower_dBm) + showUnit_dBm
                //         Layout.fillHeight: true
                //         verticalAlignment: Text.AlignVCenter
                //         Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                //         font.pixelSize: rectangle.height/8
                //         horizontalAlignment: Text.AlignHCenter
                //         Layout.fillWidth: true
                //         font.family: fontNumericFamily
                //         font.weight: Font.DemiBold
                //         font.letterSpacing: 0.8
                //     }

                //     MyProgress {
                //         id: progress_rssi
                //         Layout.fillWidth: true
                //         Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                //         Layout.preferredHeight: rectangle.height/40
                //         colorStye: false
                //         numcolorStye: 0
                //         strengthYellow: 0
                //         strengthRed: 0
                //         // arcEnd: sanitizeDbm(_rssiPower_dBm)
                //         arcEnd: _rssiPower_dBm
                //     }
                // }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: rectangle.width
                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop

                ColumnLayout {
                    visible: false
                    spacing: 2
                    Layout.fillHeight: true
                    Layout.preferredWidth: rectangle.width/2
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    Text {
                        id: element5
                        color: cSubtle
                        text: qsTr("Reflacted\nPower")
                        Layout.fillWidth: true
                        verticalAlignment: Text.AlignBottom
                        horizontalAlignment: Text.AlignHCenter
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        font.pixelSize: rectangle.height/20
                        // font.family: fontHeadlineFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.4
                    }

                    Text {
                        id: rwdPower
                        color: cText
                        text: watt ? (_rwdPowerWatt < 500 ? (_rwdPowerWatt*1).toFixed(2) + showUnit_watt: (_rwdPowerWatt/1000).toFixed(2) +"kW") : _rwdPowerDB.toFixed(2)  + showUnit_dBm
                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        font.pixelSize: Math.max(10, rectangle.height/15 - 5)
                        // font.family: fontNumericFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.6
                    }
                    MyProgress {
                        id: rewardpowerProgressBar
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        Layout.preferredHeight: rectangle.height/50
                        colorStye: false
                        numcolorStye: 0
                        strengthRed: 0
                        strengthYellow: 0
                        arcEnd: (_rwdPowerWatt/(_maxFwdPowerWatt/2))*100
                    }
                }

                ColumnLayout {
                    spacing: 2
                    Layout.fillHeight: true
                    Layout.preferredWidth: rectangle.width/2
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    Text {
                        id: vswrBoxText
                        color: cSubtle
                        text: qsTr("VSWR")
                        Layout.fillWidth: true
                        verticalAlignment: Text.AlignBottom
                        horizontalAlignment: Text.AlignHCenter
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        font.pixelSize: rectangle.height/20
                        // font.family: fontHeadlineFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.4
                    }

                    Text {
                        id: element2
                        color: cText
                        text: (_vswr*1).toFixed(3)
                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignHCenter
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        font.pixelSize: Math.max(10, rectangle.height/15 - 5)
                        // font.family: fontNumericFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.6
                    }

                    MyProgress_ {
                        id: vswrProgressBar
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        Layout.preferredHeight: rectangle.height/50
                        colorStye: false
                        numcolorStye: 0
                        strengthRed: 0
                        strengthYellow: 0
                        arcEnd: (_vswr/10)*100
                    }
                }

                ColumnLayout {
                    id: rssiBox
                    spacing: 6

                    Text {
                        id: rssiBoxText
                        color: cSubtle
                        text: qsTr("RSSI")
                        font.pixelSize: rectangle.height/20
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignBottom
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        // font.family: fontHeadlineFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.4
                    }

                    // ค่าสเกล
                    property real maxMw: 100.0
                    property real minDbm: -120.0
                    property real maxDbm: 0.0
                    function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)) }
                    property real rssiMw:  Math.max(0, _rssiPower_mWatt)
                    property real rssiDbm: sanitizeDbm(_rssiPower_dBm)

                    Text {
                        height: 69
                        color: cText
                        text: (sanitizeDbm(_rssiPower_dBm) + " dBm")
                        font.pixelSize: Math.max(10, rectangle.height/15 - 5)
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                        // font.family: fontNumericFamily
                        font.family: uiFamily
                        font.weight: Font.DemiBold
                        font.letterSpacing: 0.6
                    }

                    MyProgress_RSSI {
                        id: rssiProgressBar
                        numcolorStye: 0
                        colorStye: false
                        strengthYellow: 0
                        strengthRed: 0
                        property real percent_dbm: 100 * rssiBox.clamp((rssiBox.rssiDbm - rssiBox.minDbm) /
                                                                       (rssiBox.maxDbm - rssiBox.minDbm), 0, 1)
                        arcEnd: sanitizeDbm(_rssiPower_dBm)
                        Layout.preferredHeight: rectangle.height/50
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    }

                    Layout.preferredWidth: rectangle.width/2
                    Layout.fillHeight: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                }
            }

            RowLayout {
                id: radioInfo
                z: 3
                Layout.rightMargin: 4
                Layout.leftMargin: 4
                Layout.preferredHeight: rectangle.height/6
                visible: _radioConnected & _radioVisible
                Layout.fillHeight: false
                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                Layout.preferredWidth: rectangle.width
                Layout.fillWidth: true

                Rectangle {
                    id: rectangle11
                    height: 60
                    color: "transparent"
                    radius: 3
                    Layout.fillWidth: true
                    opacity: 1
                    Layout.fillHeight: true
                    border.color: cBorder
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent

                        Label {
                            id: label29
                            color: cText
                            text: qsTr("CH:")+_mchSEL
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                            Layout.preferredHeight: 33
                            verticalAlignment: Text.AlignVCenter
                            // font.family: fontHeadlineFamily
                            font.family: uiFamily
                            font.pixelSize: rectangle.height/20
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Button {
                                id: setMEMCHInc
                                text: (height/2) < font.pixelSize ? "" : qsTr("-")
                                font.family: uiFamily
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignRight | Qt.AlignBottom
                                Layout.preferredHeight: 50
                                visible: true
                                onClicked: {
                                    if (0 < currentMEMCH  <= 10){
                                        setCurrentMEMCH = currentMEMCH - 1
                                        if (setCurrentMEMCH <= 0)  setCurrentMEMCH = 10
                                        setMemChSel = setCurrentMEMCH.toString()
                                    }
                                }
                            }
                            Button {
                                id: setMEMCHDec
                                text: (height/2) < font.pixelSize ? "" : qsTr("+")
                                font.family: uiFamily
                                padding: 10
                                spacing: 5
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                                Layout.preferredHeight: 50
                                visible: true
                                onClicked: {
                                    if (0 < currentMEMCH  <= 10){
                                        setCurrentMEMCH = currentMEMCH + 1
                                        if (setCurrentMEMCH > 10)  setCurrentMEMCH = 1
                                        setMemChSel = setCurrentMEMCH.toString()
                                    }
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: rectangle14
                    color: "transparent"
                    radius: 5
                    Layout.fillWidth: true
                    opacity: 1
                    Layout.fillHeight: true
                    border.color: cBorder
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent

                        Label {
                            visible: parent.height > 50
                            id: label32
                            color: cText
                            text: qsTr("SQL")
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                            verticalAlignment: Text.AlignVCenter
                            // font.family: fontHeadlineFamily
                            font.family: uiFamily
                            font.pixelSize: rectangle.height/20
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                        }

                        ComboBox {
                            id: comboBoxSqlLevel
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                            Layout.fillHeight: true
                            textRole: "text"
                            Material.background: "#00000000"
                            model: sqlModel
                            currentIndex: _sqlLevel
                            displayText: currentIndex
                            font.pixelSize: rectangle.height/20
                            // font.family: fontHeadlineFamily
                            font.family: uiFamily
                            font.weight: Font.DemiBold
                            onCurrentIndexChanged: {
                                setSqlLevel = currentIndex
                                if (setSqlLevel <= 0)  setSqlLevel = 0
                                sqlLevelCmmd = setSqlLevel.toString()
                            }
                        }
                    }
                }

                Rectangle {
                    id: rectangle12
                    color: "transparent"
                    radius: 5
                    Layout.fillWidth: true
                    opacity: 1
                    Layout.fillHeight: true
                    border.color: cBorder
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent

                        Label {
                            id: label31
                            color: cText
                            text: _setRFPWR != ""  ? _setRFPWR : "POWER"
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                            Layout.preferredHeight: 33
                            verticalAlignment: Text.AlignVCenter
                            // font.family: fontHeadlineFamily
                            font.family: uiFamily
                            font.pixelSize: rectangle.height/20
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Button {
                                id: _setRFPWRL1
                                text: (height/2) < font.pixelSize ? "" : qsTr("L1")
                                font.family: uiFamily
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                                Layout.preferredHeight: 50
                                Layout.preferredWidth: 42
                                visible: true
                                onClicked: { setTxOutputLevel = "L1" }
                            }

                            Button {
                                id: _setRFPWRL2
                                text: (height/2) < font.pixelSize ? "" : qsTr("L2")
                                font.family: uiFamily
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
                                Layout.preferredHeight: 50
                                Layout.preferredWidth: 42
                                visible: true
                                onClicked: { setTxOutputLevel = "L2" }
                            }

                            Button {
                                id: _setRFPWRH
                                text: (height/2) < font.pixelSize ? "" : qsTr("H")
                                font.family: uiFamily
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignRight | Qt.AlignBottom
                                Layout.preferredHeight: 50
                                Layout.preferredWidth: 42
                                visible: true
                                onClicked: { setTxOutputLevel = "H" }
                            }
                        }
                    }
                }

                Rectangle {
                    id: rectanglethermo
                    color: "transparent"
                    radius: 5
                    opacity: 1
                    Layout.fillHeight: true
                    border.color: cBorder
                    border.width: 1
                    Layout.fillWidth: true

                    ColumnLayout {
                        anchors.fill: parent

                        Label {
                            id: thermo1
                            color: cText
                            text: qsTr("TEMP")
                            Layout.fillHeight: true
                            Layout.preferredHeight: 33
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                            verticalAlignment: Text.AlignVCenter
                            // font.family: fontHeadlineFamily
                            font.family: uiFamily
                            font.pixelSize: rectangle.height/20
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                        }

                        Label {
                            id: thermo
                            color: cText
                            text: _thermoText != "" ? _thermoText + "°C" : "-°C"
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                            verticalAlignment: Text.AlignVCenter
                            // font.family: fontNumericFamily
                            font.family: uiFamily
                            font.pixelSize: Math.max(10, rectangle.height/20 - 5)
                            font.weight: Font.DemiBold
                            font.letterSpacing: 0.6
                            horizontalAlignment: Text.AlignHCenter
                        }
                    }
                }
            }

            // สถานะ RX/TX: ใช้ขาว/ดำ แทนสี
            Rectangle {
                x: 4; y: 4
                id: rectangle2
                width: height*2
                height: (rectangle.height/30)*2
                radius: height/2
                border.color: "#19000000"
                border.width: 6
                visible: _radioConnected & (_busy || _txOn)
                color: (_busy || _txOn) ? "#FFFFFFFF" : "#80FFFFFF"
                Label {
                    id: label1
                    text: _busy & _txOn ? qsTr("TRX") : _busy ? "RX" : _txOn ? "TX" : "--"
                    anchors.fill: parent
                    verticalAlignment: Text.AlignTop
                    horizontalAlignment: Text.AlignHCenter
                    color: "#000000"
                    font.pixelSize: rectangle.height/30
                    visible:  _busy || _txOn
                    // font.family: fontHeadlineFamily
                    font.family: uiFamily
                    font.weight: Font.DemiBold
                    font.letterSpacing: 0.6
                }
            }
        }
        // คลิกได้ทั้งกรอบใหญ่
        MouseArea {
            id: fullRectClick
            anchors.fill: parent
            z: -1                         // อยู่ใต้ลูก ๆ เพื่อไม่บังปุ่มภายใน
            acceptedButtons: Qt.LeftButton
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor

            // ให้ทำงานเหมือนกดปุ่ม title เดิม
            onClicked: button.clicked()
        }
    }

    // -------- Overlay: Not Connected (NO BLUR) --------
    Rectangle {
        id: rectangle1
        visible: _connectionStatus == false
        anchors.fill: parent
        radius: parent.height/50
        color: "#33000000"     // ดำโปร่งใส ~20% แทนเบลอ
        border.color: cBorder
        border.width: 3
        z: 999

        ColumnLayout {
            anchors.fill: parent
            spacing: Math.max(12, height*0.02)

            Image {
                id: ncImage
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                Layout.preferredHeight: Math.min(parent.height * 0.45, 320)
                Layout.preferredWidth:  Layout.preferredHeight
                source: "images/warning-icon.png"
                fillMode: Image.PreserveAspectFit
                asynchronous: true
                cache: true
                mipmap: true
                sourceSize.width:  Math.round(width  * 2)
                sourceSize.height: Math.round(height * 2)
            }

            Label {
                id: ncLabel
                color: "#FFC107" // เหลืองส้มสว่าง (Amber)
                text: qsTr("Not Connected")
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                font.pixelSize: Math.min(parent.height * 0.12, 56)
                // font.family: fontHeadlineFamily
                font.family: uiFamily
                font.weight: Font.DemiBold
                font.letterSpacing: 1.2
                renderType: Text.NativeRendering
            }
        }
    }
}

