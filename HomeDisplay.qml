import QtQuick 2.0

Item {
    // property real row: 4
    // property real column: 4
    GridView {
        id: gridView
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.bottomMargin: 0
        anchors.topMargin: 0
        anchors.fill: parent
        clip: true
        flow: GridView.FlowLeftToRight
        //        flickableDirection: Flickable.HorizontalFlick
        contentHeight: (height/row)
        contentWidth: (width/column)
        cellHeight: height/row
        cellWidth: width/column
        delegate: Item {
            id: itemMonitor
            height: gridView.cellHeight
            width: gridView.cellWidth

            RFMonItem{
                height: (gridView.height/row)*0.95
                width: (gridView.width/column)*0.95
                anchors.centerIn: parent
                listSize: listTx.count

                _txIndex: txIndex
                _fwdPowerWatt: fwdPowerWatt
                _fwdPowerDB: fwdPowerDB
                _maxFwdPowerWatt: maxFwdPowerWatt
                _maxFwdPowerDB: maxFwdPowerDB
                _rwdPowerWatt: rwdPowerWatt
                _rwdPowerDB: rwdPowerDB
                _maxRwdPowerWatt: maxRwdPowerWatt
                _maxRwdPowerDB: maxRwdPowerDB
                _vswr: vswr
                _connectionStatus: connectionStatus
                _stationName: stationName
                _frequency: frequency
                _databaseId: databaseId
                _radioVisible: true

                _rssiPower_mWatt: mrssi
                _rssiPower_dBm: rssiPower
                _radioTemp: radioTemp
                _targetPower: targetPower
                _radioConnected: radioConnected
                _mchSEL : mchSEL
                _sqlLevel: sqlLevel
                _setRFPWR: setRFPWR
                _thermoText: thermoText
                _busy: busy
                _txOn: txOn
                _ttyDev: ttyDev

                _warningRssiInterlock: warningRssiInterlock
                _alertRssiInterlock: alertRssiInterlock
                _warningVSWRInterlock: warningVSWRInterlock
                _alertVSWRInterlock: alertVSWRInterlock
                _warningPowerInterlock: warningPowerInterlock
                _alertPowerInterlock: alertPowerInterlock

                // property real maxWPower    : role("maxWPower",     50)
                // property real warningWPower: role("warningWPower", 50)
                // property real alertWPower  : role("alertWPower",   50)

                // property real warningVSWR  : role("warningVSWR",   1.00)
                // property real alertVSWR    : role("alertVSWR",     1.00)

                // property real warningRssi  : role("warningRssi",  -90)
                // property real alertRssi    : role("alertRssi",    -90)

                button.onClicked: {
                    if (listView.currentIndex != 6)
                    {
                        currentDashboard = txIndex
//                        stackView.pop(null)
                        listView.currentIndex = 6
                        currentTxIDDashboard = _txIndex
                    }
                    console.log(
                        "_txIndex: " + txIndex +
                        "  _fwdPowerWatt: " + fwdPowerWatt +
                        "  _fwdPowerDB: " + fwdPowerDB +
                        "  _maxFwdPowerWatt: " + maxFwdPowerWatt +
                        "  _maxFwdPowerDB: " + maxFwdPowerDB +
                        "  _rwdPowerWatt: " + rwdPowerWatt +
                        "  _rwdPowerDB: " + rwdPowerDB +
                        "  _maxRwdPowerWatt: " + maxRwdPowerWatt +
                        "  _maxRwdPowerDB: " + maxRwdPowerDB +
                        "  _vswr: " + vswr +
                        "  _rssi: " + rssiPower
                    );
                }

            }
        }
        model: listTx
    }
}
