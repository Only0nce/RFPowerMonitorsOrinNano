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
    property alias axisY1: axisY1
    property alias axisX: axisX
    property string filename: "filename"
    property string title: ""
    property string xLabel: "Time"
    property string yLabel: "Watt"
    property real txCurrentActive: currentDashboard
    property bool doubleLine: false
    property string labelformat: "%.0f"
    property bool clearChart: false
    property alias chartView: chartView

    property var currentTransmitterIndex : checkCurrentRadioList(currentDashboard)
    property var lineSeries_1: listTx.get(currentTransmitterIndex).lineSeries1
    property var lineSeries_2: listTx.get(currentTransmitterIndex).lineSeries2
    property var lineSeries_3: listTx.get(currentTransmitterIndex).lineSeries3
    property var lineSeries_RSSI: listTx.get(currentTransmitterIndex).lineSeriesRSSI

    property real maxydata: listTx.get(currentTransmitterIndex).maxFwdPowerWatt
    property real y1: 0
    property real y2: 0
    property real y3: 0
    property real y4: 0
    property date x1: new Date
    property date x2: new Date
    property date x3: new Date
    property date x4: new Date

//    Settings {
//        id: settings
//        property string style: "Material"
//    }
    property real size: listTx.get(currentTransmitterIndex).dataLogger.count
    property real plotsize: lineSeries_3.count
    property date startDateTimeString: new Date
    property date stopDateTimeString: new Date

    property var zoomxV1: 0
    property var zoomxV2: 0

    property var zoomyV1: 0
    property var zoomyV2: 0

    property bool pause: false

    onSizeChanged:
    {
        if (pause == false)
            gridView1.currentIndex = size - 1


    }
    onClearChartChanged: {
        if (clearChart){
            lineSeries1.removePoints(0,lineSeries1.count)
            lineSeries2.removePoints(0,lineSeries2.count)
            lineSeries3.removePoints(0,lineSeries3.count)
            lineRSSI.removePoints(0,lineRSSI.count)
            clearChart = false
        }
    }

    onPlotsizeChanged: {
        // ป้องกัน series ยังไม่ถูกตั้งค่า
        if (!lineSeries_1 || !lineSeries_2 || !lineSeries_3 || !lineSeries_RSSI)
            return

        // ใช้จำนวนข้อมูลที่น้อยสุดของทุก series
        var n1 = lineSeries_1.count
        var n2 = lineSeries_2.count
        var n3 = lineSeries_3.count
        var n4 = lineSeries_RSSI.count
        var n  = Math.min(n1, n2, n3, n4)

        if (n < 1) return

        var idx = n - 1

        x1 = lineSeries_1.get(idx).x
        y1 = lineSeries_1.get(idx).y
        x2 = lineSeries_2.get(idx).x
        y2 = lineSeries_2.get(idx).y
        x3 = lineSeries_3.get(idx).x
        y3 = lineSeries_3.get(idx).y
        x4 = lineSeries_RSSI.get(idx).x
        y4 = lineSeries_RSSI.get(idx).y

        lineSeries1.append(x1,y1)
        lineSeries2.append(x2,y2)
        lineSeries3.append(x3,y3)
        lineRSSI.append(x4,y4)

        if (lineSeries3.count > (plotNum*1.5)) {
            lineSeries1.removePoints(0,1)
            lineSeries2.removePoints(0,1)
            lineSeries3.removePoints(0,1)
            lineRSSI.removePoints(0,1)
            startDateTimeString = lineSeries_1.get(Math.max(0, Math.floor(plotNum*0.2))).x
            stopDateTimeString  = lineSeries_1.get(n-1).x
        } else {
            startDateTimeString = lineSeries_3.get(0).x
            stopDateTimeString  = lineSeries_3.get(n-1).x
        }
    }


    onCurrentTransmitterIndexChanged: {
        lineSeries1.removePoints(0, lineSeries1.count)
        lineSeries2.removePoints(0, lineSeries2.count)
        lineSeries3.removePoints(0, lineSeries3.count)
        lineRSSI.removePoints(0, lineRSSI.count)

        lineSeries_1    = listTx.get(currentTransmitterIndex).lineSeries1
        lineSeries_2    = listTx.get(currentTransmitterIndex).lineSeries2
        lineSeries_3    = listTx.get(currentTransmitterIndex).lineSeries3
        lineSeries_RSSI = listTx.get(currentTransmitterIndex).lineSeriesRSSI  // << สำคัญ

        if (!lineSeries_1 || !lineSeries_2 || !lineSeries_3 || !lineSeries_RSSI)
            return

        var n = Math.min(lineSeries_1.count, lineSeries_2.count, lineSeries_3.count, lineSeries_RSSI.count)
        for (var i = 0; i < n; ++i) {
            var p1 = lineSeries_1.get(i)
            var p2 = lineSeries_2.get(i)
            var p3 = lineSeries_3.get(i)
            var p4 = lineSeries_RSSI.get(i)
            lineSeries1.append(p1.x, p1.y)
            lineSeries2.append(p2.x, p2.y)
            lineSeries3.append(p3.x, p3.y)
            lineRSSI.append(p4.x, p4.y)
        }
    }



    function getCurrentIndex()
    {

        //
        console.log("currentTransmitterIndex",currentTransmitterIndex,rfFMonItem._stationName,rfFMonItem._frequency)
    }

    Component.onCompleted:
    {

    }



    Rectangle
    {
        id: rectangle
        width: parent.width*0.3
        color: "#33ffffff"
        anchors.bottom: parent.bottom
        anchors.top: parent.top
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
                        if (currentTxIDDashboard != buttonID)
                        {
                            currentTxIDDashboard = buttonID
                            currentDashboard = buttonID
                        }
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
        x: parent.width*0.3
        y: 10
        color: "#00000000"
        radius: 5
        width: (parent.width*0.7) - 10
        height: (parent.height*0.5)-10


        RowLayout {
            x: 0
            y: 0
            spacing: 10

            RFMonItem
            {
                id: rfFMonItem
                Layout.preferredHeight: rectangle1.height
                Layout.preferredWidth: (rectangle1.width-5)/2
                _connectionStatus : listTx.get(currentTransmitterIndex).connectionStatus
                _frequency : listTx.get(currentTransmitterIndex).frequency
                _fwdPowerDB : listTx.get(currentTransmitterIndex).fwdPowerDB
                _fwdPowerWatt : listTx.get(currentTransmitterIndex).fwdPowerWatt
                _maxFwdPowerDB : listTx.get(currentTransmitterIndex).maxFwdPowerDB
                _maxFwdPowerWatt : listTx.get(currentTransmitterIndex).maxFwdPowerWatt
                _maxRwdPowerDB : listTx.get(currentTransmitterIndex).maxRwdPowerDB
                _maxRwdPowerWatt : listTx.get(currentTransmitterIndex).maxRwdPowerWatt
                _rwdPowerDB : listTx.get(currentTransmitterIndex).rwdPowerDB
                _rwdPowerWatt : listTx.get(currentTransmitterIndex).rwdPowerWatt
                _stationName : listTx.get(currentTransmitterIndex).stationName
                _vswr : listTx.get(currentTransmitterIndex).vswr
                _radioVisible: false
                _warningRssi: listTx.get(currentTransmitterIndex).warningRssi
                _alertRssi: listTx.get(currentTransmitterIndex).alertRssi
                _warningVSWR: listTx.get(currentTransmitterIndex).warningVSWR
                _alertVSWR: listTx.get(currentTransmitterIndex).alertVSWR
                _warningPower: listTx.get(currentTransmitterIndex).warningWPower
                _alertPower: listTx.get(currentTransmitterIndex).alertWPower

            }

            Rectangle {
                id: rectangle2
                color: "#00ffffff"
                Layout.preferredHeight: rectangle1.height
                Layout.preferredWidth: (rectangle1.width-5)/2

                DashboardListLog {
                    id:labelLog
                    height: (rectangle1.height/row2)*0.9
                    width: (gridView1.width/column)
                    dateLabel.text: "Date"
                    timeLabel.text: "Time"
                    durationLabel.text: "Duration"
                    fwdPeakLabel.text: watt ? "FWD(W)" : "FWD(dBm)"
                    rwdPeakLabel.text:  watt ? "RWD(W)" : "RWD(dBm)"
                    vswrPeakLabel.text: "VSWR"
                    setfocus: true

                }
                GridView {
                    id: gridView1
                    anchors.topMargin: labelLog.height+5
                    anchors.fill: parent
                    cellHeight: height/row2
                    clip: true
                    flow: GridView.FlowLeftToRight
                    delegate: Item {
                        id: itemMonitor1
                        width: gridView1.cellWidth
                        height: gridView1.cellHeight
                        DashboardListLog {
                            height: (gridView1.height/row2)*0.95
                            width: (gridView1.width/column)
                            date: dateList
                            time: timeList
                            vswrPeakValue: vswrList
                            duration: durationList
                            fwdAvValue: watt ? fwdWattList : fwd_dBmList
                            rwdPeakValue: watt ? rwdWattList : rwd_dBmList
                        }
                    }
                    model: listTx.get(currentTransmitterIndex).dataLogger
                    contentHeight: (height/row2)
                    cellWidth: width/column
                    contentWidth: (width/column)
                    onDragStarted:
                    {
                        pause = true
                    }
                }

                ToolButton {
                    id: pauseButton
                    x: 157
                    width: 45
                    height: 45
                    anchors.top: parent.top
                    anchors.topMargin: 50
                    anchors.right: parent.right
                    visible: pause
                    ColorOverlay {
                        color: "#AAffffff"
                        source: fullscreenImg1
                        anchors.fill: fullscreenImg1
                    }
                    contentItem: Image {
                        id: fullscreenImg1
                        anchors.bottomMargin: 15
                        source: pause == false ? "images/pause.png" : "images/play.png"
                        verticalAlignment: Image.AlignVCenter
                        anchors.rightMargin: 15
                        anchors.topMargin: 15
                        anchors.leftMargin: 15
                        fillMode: Image.PreserveAspectFit
                        horizontalAlignment: Image.AlignHCenter
                    }
                    opacity: 0.3
                    onClicked: {
                        if (pause) pause = false
                        else pause = true
                    }
                }
            }
        }
    }

    property bool isFullscreen: false
    function setFullscreen(on) {
        isFullscreen = on
        if (on) {
            // เต็มจอ
            rectangle5.width  = dashboard.width
            rectangle5.height = dashboard.height
            rectangle5.x = 0
            rectangle5.y = 0
            chartGrid.columns = 1         // << แปลงเป็น column (กราฟบน-ล่าง)
        } else {
            // กลับไปตำแหน่ง/ขนาดเดิม
            rectangle5.x = dashboard.width*0.3
            rectangle5.y = (dashboard.height*0.5)+5
            rectangle5.width  = (dashboard.width*0.7) - 5
            rectangle5.height = (dashboard.height*0.5) - 15
            chartGrid.columns = 2         // << แปลงเป็น row (สองกราฟข้างกัน)
        }
    }

    Rectangle {
        id: rectangle5
        x: parent.width*0.3
        y: (parent.height*0.5)+5
        width:  (parent.width*0.7) - 5
        height: (parent.height*0.5)-15
        border.color: "#00000000"
        color: "#00000000"
        radius: 5
        Layout.fillHeight: true
        Layout.fillWidth: true

        RowLayout {
            anchors.fill: parent
            spacing: 6



            GridLayout {
                id: chartGrid
                // anchors.fill: parent
                rowSpacing: 6
                columnSpacing: 6
                columns: 2              // เริ่มต้นเป็น row (ข้างกัน)
                // ===== กราฟซ้าย: TX (FWD/RWD/VSWR) =====
                Item {
                    Layout.fillHeight: true
                    Layout.fillWidth: true

                    // ป้าย TX
                    Rectangle {
                        width: 50; height: 22; radius: 4; color: "#ff5252"
                        anchors.top: parent.top; anchors.left: parent.left; anchors.margins: 6
                        Text { anchors.centerIn: parent; text: "TX"; font.bold: true; font.pointSize: 12; color: "white" }
                    }

                    ChartView {
                        id: chartView
                        anchors.fill: parent
                        anchors.topMargin: 30
                        animationOptions: ChartView.NoAnimation
                        theme: ChartView.ChartThemeDark
                        property bool openGL: true
                        property bool openGLSupported: true
                        onOpenGLChanged: {
                            if (openGLSupported) {
                                series("FWD").useOpenGL = openGL;
                                series("RWD").useOpenGL = openGL;
                                series("VSWR").useOpenGL = openGL;
                            }
                        }
                        Component.onCompleted: {
                            if (!series("FWD").useOpenGL) {
                                openGLSupported = false
                                openGL = false
                            }
                        }
                        legend { visible: false; font.bold: true; font.pointSize: 10 }
                        margins { bottom: 0; left: 0; right: 0; top: 0 }

                        ValueAxis {
                            id: axisY1
                            min: minydata
                            max: maxydata
                            gridVisible: true
                            gridLineColor:  "#1AAAAAAA"
                            labelsColor: "#FFFFFF"
                            labelFormat: labelformat
                            titleText: yLabel
                        }
                        ValueAxis {
                            id: axisY2
                            min: 0
                            max: 2
                            gridVisible: true
                            gridLineColor:  "#1A555555"
                            labelsColor: "#FFFFFF"
                            labelFormat: "%.1f"
                            titleText: "VSWR"
                        }

                        function toMsecsSinceEpoch(date) { return date.getTime(); }

                        DateTimeAxis {
                            id: axisX
                            min: startDateTimeString
                            max: stopDateTimeString
                            gridVisible: true
                            gridLineColor:  "#1AAAAAAA"
                            labelsColor: "#FFFFFF"
                            format: "hh:mm"
                            tickCount: 10
                            titleText: xLabel
                        }

                        LineSeries {
                            id: lineSeries1
                            name: "FWD"
                            color: "#00FF00"
                            axisX: axisX
                            axisY: axisY1
                        }
                        LineSeries {
                            id: lineSeries2
                            name: "RWD"
                            color: "#FFFF00"
                            axisX: axisX
                            axisY: axisY1
                        }
                        LineSeries {
                            id: lineSeries3
                            name: "VSWR"
                            color: "#00FFFF"
                            axisX: axisX
                            axisY: axisY2
                        }
                    }
                }

                // ===== กราฟขวา: RX (RSSI/VSWR) =====
                Item {
                    Layout.fillHeight: true
                    Layout.fillWidth: true

                    // ป้าย RX
                    Rectangle {
                        width: 50; height: 22; radius: 4; color: "#448aff"
                        anchors.top: parent.top; anchors.left: parent.left; anchors.margins: 6
                        Text { anchors.centerIn: parent; text: "RX"; font.bold: true; font.pointSize: 12; color: "white" }
                    }

                    ChartView {
                        id: chartRxView
                        anchors.fill: parent
                        anchors.topMargin: 30
                        animationOptions: ChartView.NoAnimation
                        theme: ChartView.ChartThemeDark

                        // --- ranges เริ่มต้น ---
                        property real rssiMin: -120
                        property real rssiMax: 0

                        // --- OpenGL toggle ---
                        property bool openGL: true
                        property bool openGLSupported: true
                        onOpenGLChanged: {
                            if (openGLSupported) {
                                lineRSSI.useOpenGL = openGL
                            }
                        }
                        Component.onCompleted: {
                            if (!lineRSSI.useOpenGL) { openGLSupported = false; openGL = false }
                        }

                        legend { visible: false; font.bold: true; font.pointSize: 10 }
                        margins { bottom: 0; left: 0; right: 0; top: 0 }

                        DateTimeAxis {
                            id: axisRxX
                            min: axisX.min
                            max: axisX.max
                            gridVisible: true
                            labelsColor: "#FFFFFF"
                            format: "hh:mm"
                            tickCount: 10
                            titleText: xLabel
                        }

                        ValueAxis {
                            id: axisY_RSSI
                            min: chartRxView.rssiMin
                            max: chartRxView.rssiMax
                            gridVisible: true
                            gridLineColor: "#1AAAAAAA"
                            labelsColor: "#FFFFFF"
                            labelFormat: "%.0f"
                            titleText: "RSSI (dBm)"
                        }

                        LineSeries {
                            id: lineRSSI
                            name: "RSSI"
                            color: "#00FF00"
                            axisX: axisRxX
                            axisY: axisY_RSSI
                        }

                        // // Methods feed ข้อมูล
                        // function appendRssi(dateOrMs, rssiDbm) {
                        //     var x = (typeof dateOrMs === "number") ? dateOrMs : dateOrMs.getTime()
                        //     lineRSSI.append(x, rssiDbm)
                        // }
                        // function setRssiRange(minDbm, maxDbm) { rssiMin = minDbm; rssiMax = maxDbm }
                    }
                }
            }
        }



        Label {
            id: label
            x: 97
            y: 0
            height: 20
            text: title
            anchors.right: parent.right
            anchors.rightMargin: 0
            font.bold: true
            font.pointSize: 12
            anchors.top: parent.top
            anchors.topMargin: 0
            verticalAlignment: Text.AlignTop
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }

        MouseArea {
            visible: false
            anchors.fill: parent
            hoverEnabled  : true

            onDoubleClicked: {
                if (rectangle5.x == 0){
                    rectangle5.x = dashboard.width*0.3
                    rectangle5. y = (dashboard.height*0.5)+5
                    rectangle5.width =  (dashboard.width*0.7) - 5
                    rectangle5.height = (dashboard.height*0.5)-15
                }
                else
                {
                    rectangle5.width = dashboard.width
                    rectangle5.height = dashboard.height
                    rectangle5.x = 0
                    rectangle5.y = 0
                }

            }

            onWheel: {
                //            var cp1 = chartView.mapToValue(Qt.point(mouseX, mouseY), lineSeries1);
                //            var cp2 = chartView.mapToValue(Qt.point(mouseX, mouseY), lineSeries2);

                //            console.log(cp.y,cp.x)
                //            chartView.zoomReset();
                //            var center_x = cp.x
                //            var center_y = cp.y
                //            var width_zoom = height/2;
                //            var height_zoom = width/2;
                //            var r = Qt.rect(center_x-width_zoom/2, center_y - height_zoom/2, width_zoom, height_zoom)

                if (wheel.angleDelta.y > 0){
                    chartView.zoomIn()
                }else{
                    chartView.zoomOut()
                }
            }
            onPositionChanged:
            {
                zoomyV1 = mouseY
                if((zoomyV2 > zoomyV1) & ((zoomyV2 - zoomyV1) > 10))
                {
                    chartView.scrollDown(10)
                }
                else if((zoomyV1 > zoomyV2) & ((zoomyV1 - zoomyV2) > 10))
                {
                    chartView.scrollUp(10)
                }
                zoomyV2 = mouseY

                zoomxV1 = mouseX
                if((zoomxV1 > zoomxV2) & ((zoomxV1-zoomxV2) > 10))
                {
                    chartView.scrollLeft(10)
                }
                else if((zoomxV2 > zoomxV1) & ((zoomxV2-zoomxV1) > 10))
                {
                    chartView.scrollRight(10)
                }
                zoomxV2 = mouseX

            }
        }


        PinchArea{
            id: pa
            anchors.fill: parent
            visible: true
            onPinchUpdated: {
                chartView.zoomReset();
                var center_x = pinch.center.x
                var center_y = pinch.center.y
                var width_zoom = height/pinch.scale;
                var height_zoom = width/pinch.scale;
                var r = Qt.rect(center_x-width_zoom/2, center_y - height_zoom/2, width_zoom, height_zoom)
                chartView.zoomIn(r)
            }
        }

        MouseArea {
            id: zoomY
            width: parent.height*0.25
            visible: true
            anchors.top: parent.top
            anchors.topMargin: 0
            anchors.bottom: parent.bottom
            anchors.bottomMargin: parent.height*0.25
            anchors.left: parent.left
            anchors.leftMargin: 0
            hoverEnabled: true
            onWheel: {
                if (wheel.angleDelta.y > 0){
                    chartView.scrollUp(50)
                }else{
                    chartView.scrollDown(50)
                }
            }
            onPositionChanged:
            {
                zoomyV1 = mouseY
                if((zoomyV2 > zoomyV1) & ((zoomyV2 - zoomyV1) > 10))
                {
                    chartView.scrollDown(10)
                }
                else if((zoomyV1 > zoomyV2) & ((zoomyV1 - zoomyV2) > 10))
                {
                    chartView.scrollUp(10)
                }
                zoomyV2 = mouseY

            }
        }

        MouseArea {
            id: zoomX
            height: parent.height*0.25
            visible: true
            anchors.right: parent.right
            anchors.rightMargin: 0
            anchors.left: parent.left
            anchors.leftMargin: parent.height*0.25
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 0
            hoverEnabled: true
            onWheel: {
                if (wheel.angleDelta.y > 0){
                    chartView.scrollLeft(50)
                }else{
                    chartView.scrollRight(50)
                }
            }
            onPositionChanged:
            {
                zoomxV1 = mouseX
                if((zoomxV1 > zoomxV2) & ((zoomxV1-zoomxV2) > 10))
                {
                    chartView.scrollLeft(10)
                }
                else if((zoomxV2 > zoomxV1) & ((zoomxV2-zoomxV1) > 10))
                {
                    chartView.scrollRight(10)
                }
                zoomxV2 = mouseX
            }
        }
        // === ปุ่ม Fullscreen: กดแล้วสลับ layout + reset ซูมทั้งสองกราฟ ===
        ToolButton {
            id: fullscreenButton
            width: 60; height: 60
            anchors.left: parent.left; anchors.leftMargin: 0
            anchors.bottom: parent.bottom
            opacity: 0.8
            contentItem: Image {
                id: fullscreenImg
                anchors.margins: 15
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
                source: "images/full-screen.png"
                verticalAlignment: Image.AlignVCenter
                horizontalAlignment: Image.AlignHCenter
            }
            ColorOverlay { anchors.fill: fullscreenImg; source: fullscreenImg; color: "#50FFFFFF" }

            onClicked: {
                // รีเซ็ตซูมทั้งสองกราฟก่อน
                if (chartView)   chartView.zoomReset()
                if (chartRxView) chartRxView.zoomReset()

                // toggle fullscreen + สลับเป็น column/row
                setFullscreen(!isFullscreen)
            }
        }
    }
}

/*##^##
Designer {
    D{i:0;autoSize:true;height:480;width:640}
}
##^##*/
