import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.1
import QtQml 2.2
import QtWebSockets 1.0
import QtQuick.Window 2.2
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQuick.Controls.Universal 2.1
import QtQuick.Dialogs 1.2
import QtGraphicalEffects 1.0
import QtQuick.VirtualKeyboard 2.3
import MouseEventSpy 1.0


ApplicationWindow {
    id: window
    visible: true
    width: 1280
    height: 800
    title: qsTr("Tabs")
    property string colorPink : "#E91E63"

    // ===== Header text (แก้ loop) =====
    property string headerText: "iView"

    Material.theme: Material.Light
    Material.accent: colorPink
    // property real displayTimeout: 10000 //12Hr
    property real displayTimeout: 43200000 //12Hr
    property real logoutTimeout: 0 //12Hr
    property bool logoutTimeoutState: false //12Hr
    property real plotNum: 3000
    signal getScreenshot()
    signal qmlCommand(string msg)
    signal transmitterModelUpdated(int txId)
    signal rfMonitor(int txId)
    property real rssi: 0
    property string pwdMonitor: ""
    property bool interlock_logout: false

    property int myCurrentIndex: 0
    property int myCurrentIndexLogout: 0
    property int myCurrentIndexRole: 0
    property bool curWifiOn: false
    property bool curHotspotOn: false
    property string cur_ssid: "ssid"
    property int cur_Signallevel: 0
    property bool cur_Encryptionkey: true
    property bool cur_connected: false
    property string cur_password: ""

    property real wifiSignalLevel: 50
    property bool wificonnectstatus: false

    property bool curWifiDHCPOn: false
    property bool curHotspotDHCPOn: false
    property bool curLanDHCPOn: false

    property var myOIDModel: [
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "2.2.2.2.2.2.2222.2.2.2.2.2.22.2.2.2",
        "0.0.0.0.0.0.0000.0.0.0.0.0.00.0.0.0",
        "1.1.1.1.1.1.1111.1.1.1.1.1.11.1.1.1",
        "manual"
    ]

    property bool watt: true
    property real currentDashboard: 0
    property real currentTxIDsettingup: 0
    property real currentSNMPIDsettingup: 0
    property real currentRoleIDsetingup: 0
    property real currentTxIDDashboard: 0
    property string backgroundColor: "#151515"
    property real column: 1
    property real row: 1
    property real radioListCount: listTx.count
    property real currentRoleIDSelected: 0

    property var fwdWattList: []
    property var rwdWattList: []
    property var vswrList: []
    property var datetimeList: []

    property bool eth0dhcpMethod: true

    property string eth0CurrentIPAddress: ""
    property string eth0CurrentSubnet: ""
    property string eth0CurrentGateway: ""
    property string eth0CurrentPriDNS: ""
    property string eth0CurrentSecDNS: ""
    property string eth0MacAddress: ""

    //wlan0
    property bool wlan0dhcpMethod: true

    property string wlan0CurrentIPAddress: ""
    property string wlan0CurrentSubnet: ""
    property string wlan0CurrentGateway: ""
    property string wlan0CurrentPriDNS: ""
    property string wlan0CurrentSecDNS: ""
    property string wlan0MacAddress: ""

    //hotspot
    property bool hotspotdhcpMethod: true

    property string hotspotCurrentIPAddress: ""
    property string hotspotCurrentSubnet: ""
    property string hotspotCurrentGateway: ""
    property string hotspotCurrentPriDNS: ""
    property string hotspotCurrentSecDNS: ""
    property string hotspotMacAddress: ""
    property string hotspotPass: "iView2025"
    property string hotspotSsid: "iView"

    property bool displayOnStatus: true

    //Dashboard
    property date startDateTimePlot: new Date
    property date stopDateTimePlot: Date.fromLocaleString(locale, "03/11/2016", "dd/MM/yyyy");
    background:
        Background {
        opacity: 0.9
    }
    property string radioId0: "{\"radioID\":0,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId1: "{\"radioID\":1,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId2: "{\"radioID\":2,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId3: "{\"radioID\":3,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId4: "{\"radioID\":4,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId5: "{\"radioID\":5,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId6: "{\"radioID\":6,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId7: "{\"radioID\":7,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId8: "{\"radioID\":8,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId9: "{\"radioID\":9,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId10: "{\"radioID\":10,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId11: "{\"radioID\":11,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId12: "{\"radioID\":12,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId13: "{\"radioID\":13,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId14: "{\"radioID\":14,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    property string radioId15: "{\"radioID\":15,     \"fwdPowerWatt\": 0,     \"fwdPowerDB\": 0,     \"maxFwdPowerWatt\": 0,     \"maxFwdPowerDB\": 0,     \"rwdPowerWatt\": 0,     \"rwdPowerDB\": 0,     \"maxRwdPowerWatt\": 0,     \"maxRwdPowerDB\": 0,     \"vswr\": 1,     \"connectionStatus\": 0,     \"stationName\": \"\",     \"frequency\": 0,     \"databaseId\": 0, \"visible\":1}"
    onRadioListCountChanged: {
        if (radioListCount == 1)
        {
            column = 1
            row = 1
        }
        else if (radioListCount == 2)
        {
            column = 2
            row = 1
        }
        else if (radioListCount == 3)
        {
            column = 2
            row = 2
        }
        else if (radioListCount == 4)
        {
            column = 2
            row = 2
        }
        else if (radioListCount == 5)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 6)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 7)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 8)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 9)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 10)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 11)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 12)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 13)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 14)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 15)
        {
            column = 3
            row = 2
        }
        else if (radioListCount == 16)
        {
            column = 3
            row = 2
        }
        // console.log("radioListCount:",radioListCount);
        //        console.log("row,column",row,column)
    }

    Component.onCompleted: {
        drawer_bottomBar.open()
        computeHeader()
        //        appendRadioData(JSON.parse(radioId0))
        //        appendRadioData(JSON.parse(radioId1))
        //        appendRadioData(JSON.parse(radioId2))
        //        appendRadioData(JSON.parse(radioId3))
        //        appendRadioData(JSON.parse(radioId4))
        //        appendRadioData(JSON.parse(radioId5))
        //        appendRadioData(JSON.parse(radioId6))
        //        appendRadioData(JSON.parse(radioId7))
        //        appendRadioData(JSON.parse(radioId8))
        //        appendRadioData(JSON.parse(radioId9))
        //        appendRadioData(JSON.parse(radioId10))
        //        appendRadioData(JSON.parse(radioId11))
    }

    onCurrentRoleIDSelectedChanged: computeHeader()
//    function displayOff()
//    {
//        console.log('display off')
//        qmlCommand("{\"menuID\":\"offBacklight\"}")
//        rectangleOverlay.opacity = 1
//        contentDialog.close()
//    }


    function computeHeader() {
        try {
            var idx = checkCurrentRoleList(currentRoleIDSelected)   // map roleID -> index ใน listRole
            var name = ""
            if (idx >= 0) {
                var it = listRole.get(idx)
                name = (it && it.name) ? String(it.name) : ""
            }
            headerText = name ? ("iView — Role " + name) : "iView"
        } catch (e) {
            console.warn("computeHeader error:", e)
            headerText = "iView"
        }
    }

    function updateWifiIPAddr(JsonObject)
    {
        console.log("updateWifiIPAddr:",JsonObject)
        for (var countIndex = 0; countIndex < wlan0Address.count; countIndex++)
        {
            var titleName = wlan0Address.get(countIndex).titleName
            if (titleName === "IP Address")
                wlan0Address.setProperty(countIndex,"value", JsonObject.ipaddress)
            else if (titleName === "Gateway")
                wlan0Address.setProperty(countIndex,"value", JsonObject.gateway)
            else if (titleName === "Netmark")
                wlan0Address.setProperty(countIndex,"value", JsonObject.subnet)
            else if (titleName === "Primary DNS")
                wlan0Address.setProperty(countIndex,"value", JsonObject.pridns)
            else if (titleName === "Secondary DNS")
                wlan0Address.setProperty(countIndex,"value", JsonObject.secdns)
        }
    }

    function appendWifiScanList(JsonObject)
    {
        wifiScanList.append(
                    {
                        "list_ESSID":JsonObject.ESSID,
                        "list_password":JsonObject.password,
                        "list_BitRates":JsonObject.BitRates,
                        "list_Encryptionkey":JsonObject.Encryptionkey,
                        "list_connected":JsonObject.connected,
                        "list_Signallevel":JsonObject.Signallevel,
                    }
                    )
        if (JsonObject.connected === 1)
        {
            wificonnectstatus = true
            wifiSignalLevel = JsonObject.Signallevel
        }

    }

    function restart()
    {
        contentDialog.close()
        var displayCmd = '{"menuID":"restart"}'
        qmlCommand(displayCmd)
    }
    function shutdown()
    {
        contentDialog.close()
        var displayCmd = '{"menuID":"shutdown"}'
        qmlCommand(displayCmd)
    }
    function splitData(msgData,dataID){
        try {
            return msgData[dataID]
        }
        catch(error)
        {
            return ""
        }
    }
    function checkRadioList(radioID)
    {
        // console.log("checkRadioList",listTx.count)
        var countIndex
        for (countIndex = 0; countIndex < listTx.count; countIndex++){
            var txIndex = listTx.get(countIndex).txIndex
            if (radioID === txIndex)
                return false
        }
        return true
    }
    function checkCurrentRadioList(radioID)
    {
        // console.log("checkCurrentRadioList",listTx.count)
        var currentIndex = -1
        var countIndex
        for (countIndex = 0; countIndex < listTx.count; countIndex++){
            var txIndex = listTx.get(countIndex).txIndex
            if (radioID === txIndex){
                currentIndex = countIndex
                break
            }
        }
        return currentIndex
    }
    function checkIComID(ttydev)
    {
        var currentroleIndex = -1
        var radioID = -1
        if (ttydev === "ttyTHS1"){
            currentroleIndex = checkCurrentRoleList(currentRoleIDSelected)
            radioID = listRole.get(currentroleIndex).txId1
        }
        else if (ttydev === "ttyTHS2"){
            currentroleIndex = checkCurrentRoleList(currentRoleIDSelected)
            radioID = listRole.get(currentroleIndex).txId2
        }
        return checkCurrentRadioList(radioID)
    }

    function iComUpdateRadioData(JsonObject)
    {
        var ttyDev = JsonObject.iCom_ttyDev
        var listIndex = checkIComID(ttyDev)
        if (listIndex >= 0){
            if (JsonObject.menuID === "CTRLRSSI"){
                listTx.setProperty(listIndex,"rssi", JsonObject.CTRLrssi)
                listTx.setProperty(listIndex,"mrssi", JsonObject.CTRLmrssi)
            }
            else if (JsonObject.menuID === "CTRLTEMP"){
                listTx.setProperty(listIndex,"radioTemp", JsonObject.CTRLtemp)
                listTx.setProperty(listIndex,"thermoText", (JsonObject.CTRLtemp*1.0).toFixed(1))
            }
            else if (JsonObject.menuID === "MCHRFPWR")
                listTx.setProperty(listIndex,"setRFPWR", JsonObject.MCHrfpwr)
            else if (JsonObject.menuID === "SETMSQLLV")
                listTx.setProperty(listIndex,"sqlLevel", parseInt(JsonObject.SETMSqllv))
            else if (JsonObject.menuID === "CTRLSQL")
                listTx.setProperty(listIndex,"busy", JsonObject.CTRLsql !== "CLOSE")
            else if (JsonObject.menuID === "MCHSEL")
                listTx.setProperty(listIndex,"mchSEL", parseInt(JsonObject.MCHsel))
            else if ((JsonObject.menuID === "CTRLTX") || (JsonObject.menuID === "CTRLEPTT"))
                listTx.setProperty(listIndex,"txOn", JsonObject.CTRLtx === 1)
            if (JsonObject.menuID === "serialConnect")
                listTx.setProperty(listIndex,"radioConnected", JsonObject.connected === 1)
            else
                listTx.setProperty(listIndex,"radioConnected", true)


            listTx.setProperty(listIndex,"ttyDev", JsonObject.iCom_ttyDev)
        }
    }

    function updateRadioData(JsonObject)
    {
        var s = JSON.stringify(JsonObject)
        // console.log("JsonObject",s)
        var radioID = parseInt(JsonObject.radioID)
        var listIndex = checkCurrentRadioList(radioID)
        if (listIndex >= 0){
            if(JsonObject.visible === 0){
                listTx.remove(listIndex)
            }
            else
            {
                listTx.setProperty(listIndex,"txIndex",radioID)
                listTx.setProperty(listIndex,"fwdPowerWatt",JsonObject.fwdPowerWatt)
                listTx.setProperty(listIndex,"fwdPowerDB",JsonObject.fwdPowerDB)
                listTx.setProperty(listIndex,"maxFwdPowerWatt",JsonObject.maxFwdPowerWatt)
                listTx.setProperty(listIndex,"maxFwdPowerDB",JsonObject.maxFwdPowerDB)
                listTx.setProperty(listIndex,"rwdPowerWatt",JsonObject.rwdPowerWatt)
                listTx.setProperty(listIndex,"rwdPowerDB",JsonObject.rwdPowerDB)
                listTx.setProperty(listIndex,"maxRwdPowerWatt",JsonObject.maxRwdPowerWatt)
                listTx.setProperty(listIndex,"maxRwdPowerDB",JsonObject.maxRwdPowerDB)
                listTx.setProperty(listIndex,"vswr",JsonObject.vswr)
                listTx.setProperty(listIndex,"rssiPower",JsonObject.rssi)
                listTx.setProperty(listIndex,"warningRssiInterlock",false)
                listTx.setProperty(listIndex,"alertRssiInterlock",false)
                listTx.setProperty(listIndex,"warningVSWRInterlock",false)
                listTx.setProperty(listIndex,"alertVSWRInterlock",false)
                listTx.setProperty(listIndex,"warningPowerInterlock",false)
                listTx.setProperty(listIndex,"alertPowerInterlock",false)
                listTx.setProperty(listIndex,"connectionStatus",JsonObject.connectionStatus===1)
                listTx.setProperty(listIndex,"stationName",JsonObject.stationName)
                listTx.setProperty(listIndex,"frequency",JsonObject.frequency)
                listTx.setProperty(listIndex,"databaseId",JsonObject.databaseId)
                listTx.setProperty(listIndex,"fwdVoltage",JsonObject.fwdVoltage)
                listTx.setProperty(listIndex,"rwdVoltage",JsonObject.rwdVoltage)
                listTx.setProperty(listIndex,"calLowVoltage",JsonObject.calLowVoltage)
                listTx.setProperty(listIndex,"calHighVoltage",JsonObject.calHighVoltage)
                listTx.setProperty(listIndex,"calLowPower",JsonObject.calLowPower)
                listTx.setProperty(listIndex,"calHighPower",JsonObject.calHighPower)
                listTx.setProperty(listIndex,"calRwdOffset",JsonObject.calRwdOffset)

                if(JsonObject.insertDataLogger === 1)
                {
                    listTx.get(listIndex).dataLogger.append({"fwdWattList": JsonObject.fwdWattList, "rwdWattList": JsonObject.rwdWattList,"fwd_dBmList": JsonObject.fwd_dBmList, "rwd_dBmList": JsonObject.rwd_dBmList, "vswrList": JsonObject.vswrList, "dateList": JsonObject.dateList, "timeList": JsonObject.timeList, "durationList": JsonObject.durationList})
                    if (listTx.get(listIndex).dataLogger.count > 50)
                    {
                        listTx.get(listIndex).dataLogger.remove(1)
                    }
                }

                // console.log("qml JsonObject.insertLineSeries",JsonObject.insertLineSeries)
                if(JsonObject.insertLineSeries === 1)
                {
                    listTx.get(listIndex).lineSeries1.append({"x":new Date(),"y":JsonObject.fwdPowerWatt})
                    listTx.get(listIndex).lineSeries2.append({"x":new Date(),"y":JsonObject.rwdPowerWatt})
                    listTx.get(listIndex).lineSeries3.append({"x":new Date(),"y":JsonObject.vswr})
                    // listTx.get(listIndex).lineSeriesRSSI.append({"x":new Date(),"y":JsonObject.rssi})
                    if (listTx.get(listIndex).lineSeries1.count > plotNum)
                    {
                        listTx.get(listIndex).lineSeries1.remove(0)
                        listTx.get(listIndex).lineSeries2.remove(0)
                        listTx.get(listIndex).lineSeries3.remove(0)
                        // listTx.get(listIndex).lineSeriesRSSI.remove(0)
                    }
                   // console.log("qml insertLineSeries",listTx.get(listIndex).lineSeries1.count)
                }
                if(JsonObject.insertLineRSSI === 1)
                {
                    listTx.get(listIndex).lineSeriesRSSI.append({"x":new Date(),"y":JsonObject.rssi})
                    if (listTx.get(listIndex).lineSeriesRSSI.count > plotNum)
                    {
                        listTx.get(listIndex).lineSeriesRSSI.remove(0)
                    }
                   // console.log("qml insertLineSeries",listTx.get(listIndex).lineSeries1.count)
                }
            }
        }
    }
    function appendRadioData(JsonObject)
    {
        var radioID = parseInt(JsonObject.radioID)
        // console.log("append JsonObject.rssi",JsonObject.rssi)

        if (checkRadioList(radioID)){
            if (JsonObject.visible === 1)
            {
                listTx.append(
                            {
                                "txIndex":radioID,
                                "fwdPowerWatt":JsonObject.fwdPowerWatt,
                                "fwdPowerDB":JsonObject.fwdPowerDB,
                                "maxFwdPowerWatt":JsonObject.maxFwdPowerWatt,
                                "maxFwdPowerDB":JsonObject.maxFwdPowerDB,
                                "rwdPowerWatt":JsonObject.rwdPowerWatt,
                                "rwdPowerDB":JsonObject.rwdPowerDB,
                                "maxRwdPowerWatt":JsonObject.maxRwdPowerWatt,
                                "maxRwdPowerDB":JsonObject.maxRwdPowerDB,
                                "vswr":JsonObject.vswr,
                                "connectionStatus":JsonObject.connectionStatus === 1,
                                "stationName":JsonObject.stationName,
                                "frequency":JsonObject.frequency,
                                "databaseId":JsonObject.databaseId,
                                "fwdVoltage":JsonObject.fwdVoltage,
                                "rwdVoltage":JsonObject.rwdVoltage,
                                "calLowVoltage":JsonObject.calLowVoltage,
                                "calHighVoltage":JsonObject.calHighVoltage,
                                "calLowPower":JsonObject.calLowPower,
                                "calHighPower":JsonObject.calHighPower,
                                "calRwdOffset":JsonObject.calRwdOffset,
                                "dataLogger":[{"fwdWattList": 0, "rwdWattList": 0,"fwd_dBmList": 0, "rwd_dBmList": 0, "vswrList": 0, "dateList": "yyyy-mm-dd", "timeList": "hh:mm:ss", "durationList": "00:00"}],
                                "lineSeries1":[{"x":new Date(),"y":0.0}],
                                "lineSeries2":[{"x":new Date(),"y":0.0}],
                                "lineSeries3":[{"x":new Date(),"y":0.0}],
                                "lineSeriesRSSI":[{"x":new Date(),"y":0.0}],
                                "rssiPower": JsonObject.rssi,
                                "mrssi": 0.0,
                                "radioTemp": 0,
                                "targetPower": 0,
                                "radioConnected": false,
                                "mchSEL": 1,
                                "sqlLevel": 0,
                                "setRFPWR": "",
                                "thermoText": "",
                                "busy": false,
                                "ttyDev": "",
                                "warningRssiInterlock": false,
                                "alertRssiInterlock": false,
                                "warningVSWRInterlock": false,
                                "alertVSWRInterlock": false,
                                "warningPowerInterlock": false,
                                "alertPowerInterlock": false,
                                "txOn": false
                            }
                            )
            }
        }
        else{
            //            console.log("update radioID",radioID)
            updateRadioData(JsonObject)
        }
        if (listTx.count > 0)
            listTx.setProperty(0, "radioName", "Please Select")
    }


    //    ListElement {index:1; source: "images/radioIcon.png"; name:"Transmitter 1"; nameShow:"Transmitter 1"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }

    function checkTransmitterList(TransmitterID)
    {
        var countIndex
        for (countIndex = 0; countIndex < listTransmitter.count; countIndex++){
            var index = listTransmitter.get(countIndex).index
            if (TransmitterID === index)
                return false
        }
        return true
    }
    function getTransmitterID(currentIndex)
    {
        try {
            if (currentIndex < listTransmitter.count)
                return listTransmitter.get(currentIndex).index
            return 0
        }
        catch(error)
        {
            return 0
        }
    }
    function checkCurrentTransmitterList(TransmitterID)
    {
        var currentIndex = -1
        var countIndex
        for (countIndex = 0; countIndex < listTransmitter.count; countIndex++){
            var index = listTransmitter.get(countIndex).index
            if (TransmitterID === index){
                currentIndex = countIndex
                break
            }
        }
        return currentIndex
    }
    function updateTransmitterData(JsonObject)
    {
        var TransmitterID = parseInt(JsonObject.index)
        var listIndex = checkCurrentTransmitterList(TransmitterID)
        if (listIndex >= 0){
            if(JsonObject.visible === 0){
                listTransmitter.remove(listIndex)
            }
            else
            {
                listTransmitter.setProperty(listIndex,"index",TransmitterID)
                listTransmitter.setProperty(listIndex,"name",JsonObject.stationName)
                listTransmitter.setProperty(listIndex,"nameShow",JsonObject.stationName)

                listTransmitter.setProperty(listIndex,"maxWPower",JsonObject.maxFwdPowerWatt)
                listTransmitter.setProperty(listIndex,"warningWPower",JsonObject.warningFwdPowerWatt)
                listTransmitter.setProperty(listIndex,"warningVSWR",JsonObject.warningVSWR)
                listTransmitter.setProperty(listIndex,"warningRssi",JsonObject.warningRssi)

                listTransmitter.setProperty(listIndex,"alertWPower",JsonObject.alertFwdPowerWatt)
                listTransmitter.setProperty(listIndex,"alertVSWR",JsonObject.alertVSWR)
                listTransmitter.setProperty(listIndex,"alertRssi",JsonObject.alertRssi)

                listTransmitter.setProperty(listIndex,"warning",false)
                listTransmitter.setProperty(listIndex,"alert",false)

                listTransmitter.setProperty(listIndex,"interval",JsonObject.interval)
                listTransmitter.setProperty(listIndex,"freq",JsonObject.frequency)
                listTransmitter.setProperty(listIndex,"ipaddress",JsonObject.ipAddress)
                listTransmitter.setProperty(listIndex,"receive_enable",JsonObject.receive_enable)
                listTransmitter.setProperty(listIndex,"receive_ipaddress",JsonObject.receive_ipaddress)
                listTransmitter.setProperty(listIndex,"oid",JsonObject.oid)
            }
        }
        rfMonitor(listIndex)
    }
    function appendTransmitterData(JsonObject){
        var TransmitterID = parseInt(JsonObject.index)
        if (checkTransmitterList(TransmitterID)){
            console.log("append TransmitterID",TransmitterID)
            console.log("append receive_enable",JsonObject.receive_enable)
            console.log("append receive_ipaddress",JsonObject.receive_ipaddress)
            console.log("append oid",JsonObject.oid)
            if (JsonObject.visible === 1)
            {
                listTransmitter.append(
                            {
                                "index":TransmitterID,
                                "name":JsonObject.stationName,
                                "nameShow":JsonObject.stationName,

                                "maxWPower":JsonObject.maxFwdPowerWatt,
                                "alertWPower":JsonObject.alertFwdPowerWatt,
                                "alertVSWR":JsonObject.alertVSWR,
                                "alertRssi":JsonObject.alertRssi,

                                "warningWPower":JsonObject.warningFwdPowerWatt,
                                "warningVSWR":JsonObject.warningVSWR,
                                "warningRssi":JsonObject.warningRssi,

                                "warning":false,
                                "alert":false,

                                "interval":JsonObject.interval,
                                "freq":JsonObject.frequency,
                                "ipaddress":JsonObject.ipAddress,
                                "receive_enable":JsonObject.receive_enable,
                                "receive_ipaddress":JsonObject.receive_ipaddress,
                                "oid":JsonObject.oid,
                                "source":"images/radioIcon.png"
                            }
                            )
            }
        }
        else{
            updateTransmitterData(JsonObject)
        }
    }

    function checkRoleList(RoleID)
    {
        var countIndex
        for (countIndex = 0; countIndex < listRole.count; countIndex++){
            var index = listRole.get(countIndex).index
            if (RoleID === index)
                return false
        }
        return true
    }
    function checkOidCommand(RoleID)
    {
        var countIndex
        for (countIndex = 0; countIndex < listOidCommand.count; countIndex++){
            var index = listOidCommand.get(countIndex).index
            if (RoleID === index)
                return false
        }
        return true
    }

    function checkCurrentOidCommand(RoleID)
    {
        var currentIndex = -1
        var countIndex
        for (countIndex = 0; countIndex < listOidCommand.count; countIndex++){
            var index = listOidCommand.get(countIndex).index
            if (RoleID === index){
                currentIndex = countIndex
                break
            }
        }
        return currentIndex
    }

    function checkCurrentRoleList(RoleID)
    {
        var currentIndex = -1
        var countIndex
        for (countIndex = 0; countIndex < listRole.count; countIndex++){
            var index = listRole.get(countIndex).index
            if (RoleID === index){
                currentIndex = countIndex
                break
            }
        }
        return currentIndex
    }
    function updateRoleData(JsonObject)
    {
        var RoleID = parseInt(JsonObject.index)
        var listIndex = checkCurrentRoleList(RoleID)
        if (listIndex >= 0){
            if(JsonObject.visible === 0){
                listRole.remove(listIndex)
            }
            else
            {
                console.log("updateRoleData",RoleID,JsonObject.rs232Id1,JsonObject.rs232Id2)
                listRole.setProperty(listIndex,"index",RoleID)
                listRole.setProperty(listIndex,"name",JsonObject.name)
                listRole.setProperty(listIndex,"txId1",JsonObject.chId1)
                listRole.setProperty(listIndex,"rs232Id1",JsonObject.rs232Id1 === 1)
                listRole.setProperty(listIndex,"txId2",JsonObject.chId2)
                listRole.setProperty(listIndex,"rs232Id2",JsonObject.rs232Id2 === 1)
                listRole.setProperty(listIndex,"txId3",JsonObject.chId3)
                listRole.setProperty(listIndex,"txId4",JsonObject.chId4)
                listRole.setProperty(listIndex,"txId5",JsonObject.chId5)
                listRole.setProperty(listIndex,"txId6",JsonObject.chId6)
                listRole.setProperty(listIndex,"txId7",JsonObject.chId7)
                listRole.setProperty(listIndex,"txId8",JsonObject.chId8)
                listRole.setProperty(listIndex,"txId9",JsonObject.chId9)
                listRole.setProperty(listIndex,"txId10",JsonObject.chId10)
                listRole.setProperty(listIndex,"txId11",JsonObject.chId11)
                listRole.setProperty(listIndex,"txId12",JsonObject.chId12)
                listRole.setProperty(listIndex,"txId13",JsonObject.chId13)
                listRole.setProperty(listIndex,"txId14",JsonObject.chId14)
                listRole.setProperty(listIndex,"txId15",JsonObject.chId15)
                listRole.setProperty(listIndex,"txId16",JsonObject.chId16)
            }
        }
    }
    function updateOidCommand(JsonObject)
    {
        var RoleID = parseInt(JsonObject.id)
        var listIndex = checkCurrentOidCommand(RoleID)
        if (listIndex >= 0){
            if (JsonObject.visible === 0)
            {
                listOidCommand.remove(listIndex)
            }
            else{
                console.log("updateRoleData",RoleID)
                listOidCommand.setProperty(listIndex,"index",RoleID)
                listOidCommand.setProperty(listIndex,"name",JsonObject.name)
                listOidCommand.setProperty(listIndex,"freq",JsonObject.freq)
                listOidCommand.setProperty(listIndex,"rssi",JsonObject.rssi)
            }
        }
    }
    function appendOidCommand(JsonObject){
        var RoleID = parseInt(JsonObject.id)
        console.log("appendOidCommand::",JSON.stringify(JsonObject))
        if (checkOidCommand(RoleID)){
            listOidCommand.append(
                        {
                            "index":RoleID,
                            "name":JsonObject.name,
                            "freq":JsonObject.freq,
                            "rssi":JsonObject.rssi,
                            "source":"images/Terminal.png"
                        }
                        )
        }
        else{
            updateOidCommand(JsonObject)
        }
    }

    function appendRoleData(JsonObject){
        var RoleID = parseInt(JsonObject.index)
        if (checkRoleList(RoleID)){
            console.log("append RoleID",RoleID)
            if (JsonObject.visible === 1)
            {
                console.log("appendRoleData",RoleID,JsonObject.rs232Id1,JsonObject.rs232Id2)
                listRole.append(
                            {
                                "index":RoleID,
                                "name":JsonObject.name,
                                "txId1":JsonObject.chId1,
                                "rs232Id1":JsonObject.rs232Id1 === 1,
                                "txId2":JsonObject.chId2,
                                "rs232Id2":JsonObject.rs232Id2 === 1,
                                "txId3":JsonObject.chId3,
                                "txId4":JsonObject.chId4,
                                "txId5":JsonObject.chId5,
                                "txId6":JsonObject.chId6,
                                "txId7":JsonObject.chId7,
                                "txId8":JsonObject.chId8,
                                "txId9":JsonObject.chId9,
                                "txId10":JsonObject.chId10,
                                "txId11":JsonObject.chId11,
                                "txId12":JsonObject.chId12,
                                "txId13":JsonObject.chId13,
                                "txId14":JsonObject.chId14,
                                "txId15":JsonObject.chId15,
                                "txId16":JsonObject.chId16,
                                "source":"images/role.png"
                            }
                            )
                console.log("appendRoleData:",listRole)
            }
        }
        else{
            updateRoleData(JsonObject)
        }
    }


    function qmlSubmitTextFiled(message)
    {
               // console.log(message)
        if (message !== ""){
            var JsonObject;
            try {
                JsonObject = JSON.parse(message)
            }
            catch(error)
            {
                console.error(message)
            }
        }
        if (JsonObject.menuID === "listTransmitter")
        {
            console.log("listTransmitter",message)
            appendTransmitterData(JsonObject)
        }
        else if (JsonObject.menuID === "listRole")
        {
            appendRoleData(JsonObject)
        }
        else if (JsonObject.menuID === "listOidCommand")
        {
            appendOidCommand(JsonObject)
        }
        else if (JsonObject.menuID === "currentRoleSelected")
        {
            currentRoleIDSelected = JsonObject.id
            if (currentRoleIDSelected == -1)
                listTx.clear()
        }
        else if (JsonObject.menuID === "view_transmitter_list")
        {
            // console.log("message view_transmitter_list:",message)
            appendRadioData(JsonObject)
        }
        else if (JsonObject.iCom_ttyDev === "ttyTHS1")
        {
            iComUpdateRadioData(JsonObject)
        }
        else if (JsonObject.iCom_ttyDev === "ttyTHS2")
        {
            iComUpdateRadioData(JsonObject)
        }
        else if (JsonObject.menuID  === "network")
        {
            if( JsonObject.phyNetworkName === "eth0"){
                console.log("phyNetworkName eth0:")
                eth0dhcpMethod = (JsonObject.dhcpmethod === 1)
                eth0CurrentIPAddress = JsonObject.ipaddress
                eth0CurrentSubnet = JsonObject.subnet
                eth0CurrentGateway = JsonObject.gateway
                eth0CurrentPriDNS = JsonObject.pridns
                eth0CurrentSecDNS = JsonObject.secdns
                eth0MacAddress = JsonObject.macAddress
            }
            else if(JsonObject.phyNetworkName === "wlan0"){
                updateWifiIPAddr(JsonObject)
                curWifiDHCPOn = JsonObject.dhcpmethod === 1
                // curHotspotOn = 0

                wlan0dhcpMethod = (JsonObject.dhcpmethod === 1)
                wlan0CurrentIPAddress = JsonObject.ipaddress
                wlan0CurrentSubnet = JsonObject.subnet
                wlan0CurrentGateway = JsonObject.gateway
                wlan0CurrentPriDNS = JsonObject.pridns
                wlan0CurrentSecDNS = JsonObject.secdns
                wlan0MacAddress = JsonObject.macAddress
                console.log("phyNetworkName wlan0:",curWifiOn)
                if (curWifiOn == false){
                    wifiScanList.clear()
                    wificonnectstatus = false
                }
            }
            else if(JsonObject.phyNetworkName === "Hotspot"){
                console.log("phyNetworkName Hotspot:")
                curHotspotDHCPOn = false
                // curWifiOn = 0

                hotspotdhcpMethod = false
                hotspotCurrentIPAddress = JsonObject.ipaddress
                hotspotCurrentSubnet = JsonObject.subnet
                hotspotCurrentGateway = JsonObject.gateway
                hotspotCurrentPriDNS = JsonObject.pridns
                hotspotCurrentSecDNS = JsonObject.secdns
                hotspotMacAddress = JsonObject.macAddress
                if (curWifiOn == false){
                    wifiScanList.clear()
                    wificonnectstatus = false
                }
            }
        }
        else if(JsonObject.menuID  === "ScreenBlank")
        {
            myCurrentIndex = JsonObject.ScreenBlank
            var cal = JsonObject.time*60*1000
            if(JsonObject.time === 255){
                myDisplayTimer.stop()
            }
            else{
                displayTimeout = cal
                myDisplayTimer.restart()
            }
            console.log(message," cal:",cal, " currentIndex:",myCurrentIndex)
        }
        else if(JsonObject.menuID  === "Logout")
        {
            console.log("JsonObject.menuID: currentIndexLogout:")
            myCurrentIndexLogout = JsonObject.Logout
            var cal = JsonObject.time*60*1000
            if(JsonObject.time === 255){
                // myLogoutTimer.stop()
                console.log("myLogoutTimer.stop()")
            }
            else{
                logoutTimeout = cal
                // myLogoutTimer.stop()
                console.log("myLogoutTimer.restart()")
                // myLogoutTimer.restart()
            }
            console.log(message," cal:",cal, " currentIndexLogout:",myCurrentIndexLogout)
        }
        else if (JsonObject.menuID === "wifiFound")
        {
            appendWifiScanList(JsonObject)
            // curWifiOn = true
            // console.log("wifiFound:",curWifiOn)
        }
        else if (JsonObject.menuID === "hotspotFound")
        {
            appendWifiScanList(JsonObject)
            console.log("hotspotFound:",curWifiOn)
        }
        else if (JsonObject.menuID === "clearScan")
        {
            wifiScanList.clear()
            wificonnectstatus = false
        }
        else if (JsonObject.menuID === "offWiFi")
        {
            curWifiOn = false
            console.log("offWiFi:",curWifiOn)
        }
        else if (JsonObject.menuID === "onWiFi")
        {
            curWifiOn = true
            console.log("onWiFi:",curWifiOn)
        }
        else if (JsonObject.menuID === "alarmEvent")
        {
            // console.log("qml alarmEvent:",message)
            // 1) แปลง/ตรวจชนิด
            var obj = (typeof message === "string") ? JSON.parsemessage : message;
            if (!obj || obj.menuID !== "alarmEvent") return;

            // 2) ดึงกลุ่มค่า (บางฟิลด์อาจไม่มี เลยใส่ {} กันพัง)
            var v  = obj.values       || {};
            var t  = obj.thresholds       || {};
            var id = obj.txIndex
            var TransmitterID = parseInt(JsonObject.txIndex)
            var listIndex = checkCurrentTransmitterList(TransmitterID)

            // 3) แปลงสตริงเป็นตัวเลข (ค่าจากตัวอย่างเป็น string)
            var fwdWatt   = parseFloat(v.fwdPowerWatt);   // -> 4.2138
            var fwdDbm    = parseFloat(v.fwdPowerDB);     // -> 36.2467
            var vswr      = parseFloat(v.vswr);           // -> 1.2857
            var rssiDbm   = parseFloat(v.rssi);           // -> -113.0000
            var rwdWatt   = parseFloat(v.rwdPowerWatt);
            var rwdDbm    = parseFloat(v.rwdPowerDB);

            var maxFwdPowerWatt   = parseFloat(t.maxFwdPowerWatt);   // -> 4.2138
            var lowPowerWarningW    = parseFloat(t.lowPowerWarningW);     // -> 36.2467
            var lowPowerAlertW      = parseFloat(t.lowPowerAlertW);           // -> 1.2857
            var vswrWarning   = parseFloat(t.vswrWarning);           // -> -113.0000
            var vswrAlert   = parseFloat(t.vswrAlert);


            // if(fwdWatt >= lowPowerWarningW && fwdWatt < lowPowerWarningW){
            //     listTransmitter.setProperty(listIndex,"warning",true)
            // }
            // else if(fwdWatt >= lowPowerAlertW){
            //     listTransmitter.setProperty(listIndex,"alert",true)
            // }

            // if(vswr >= vswrWarning && vswr < vswrAlert){
            //     listTransmitter.setProperty(listIndex,"warning",true)
            // }
            // else if(vswr >= vswrAlert){
            //     listTransmitter.setProperty(listIndex,"alert",true)
            // }

            var patch = {
                // แปลงเป็นตัวเลขเสมอ กัน type เป็น string
                warningVSWRInterlock  : fwdWatt >= lowPowerWarningW && fwdWatt < lowPowerWarningW,
                alertVSWRInterlock  : fwdWatt >= lowPowerAlertW,
                warningPowerInterlock    : vswr >= vswrWarning && vswr < vswrAlert,
                alertPowerInterlock  : vswr >= vswrAlert
            }
            listTx.set(listIndex, patch)

            rfMonitor(listIndex)

            // 4) ใช้งาน/ดีบัค
            console.log("[alarmEvent]",
                        "fwdWatt", fwdWatt,
                        "fwdDbm", fwdDbm,
                        "vswr", vswr,
                        "rssiDbm", rssiDbm,
                        "rwdWatt", rwdWatt,
                        "rwdDbm", rwdDbm);

            console.log("[thredhold]",
                        "maxFwdPowerWatt", maxFwdPowerWatt,
                        "lowPowerWarningW", lowPowerWarningW,
                        "lowPowerAlertW", lowPowerAlertW,
                        "vswrWarning", vswrWarning,
                        "vswrAlert", vswrAlert);

        }
        else if (JsonObject.menuID === "getWarnParm")
        {

            console.log("getWarnParm::",message)

            var TransmitterID = parseInt(JsonObject.txIndex)
            var listIndex = checkCurrentTransmitterList(TransmitterID)

            if (listIndex < 0) {
                console.warn("updateThresholds: not found txIndex =", TransmitterID)
                return
            }
            // รองรับทั้งรูปแบบ thresholds.* และฟิลด์บน root
            var th = JsonObject.thresholds || JsonObject

            var patch = {
                // แปลงเป็นตัวเลขเสมอ กัน type เป็น string
                maxWPower: Number(th.devicePowerW ?? th.devicePower),
                warningWPower: Number(th.lowPowerWarningW ?? th.lowPowerWarning),
                alertWPower  : Number(th.lowPowerAlertW   ?? th.lowPowerAlert),
                warningVSWR  : Number(th.vswrWarning),
                alertVSWR    : Number(th.vswrAlert)
            }

            // ✅ อัปเดตโมเดลอย่างถูกต้อง (หลายค่าสำหรับแถวเดียว)
            listTransmitter.set(listIndex, patch)

            // ✅ บังคับให้ bindings ที่ใช้ get() re-evaluate
            // modelRev++
            transmitterModelUpdated(listIndex)   // << ยิงสัญญาณให้หน้า Edit รู้ตัว

            // debug
            console.log("updateThresholds ok @", listIndex, JSON.stringify(patch))
        }
        else if (JsonObject.menuID === "ssidNameHotspot")
        {
            hotspotSsid = JsonObject.ssid
            console.log("hotspotSsid:",hotspotSsid)
        }
        else if(JsonObject.menuID === "pwdMonitor"){
            pwdMonitor = JsonObject.pwdMonitor
            console.log("pwdMonitor:",pwdMonitor)
        }
        else
        {
            console.log(message)
        }
    }

    Timer {
        id: startService
        interval: 200
        running: true
        repeat: false
        onTriggered:
        {
            console.log("Component.onCompleted QML")
            qmlCommand("{\"menuID\":\"Component.onCompleted\"}")
        }
    }
    Timer {
        id: getCurrentDateTime
        interval: 200
        running: false
        repeat: true
        onTriggered:
        {
            dateTimeObject.currentTime = new Date();
            dateTimeObject.dateTimeString = dateTimeObject.currentTime.toLocaleString(dateTimeObject.locale, "ddd yyyy-MM-dd hh:mm:ss");
        }
    }
    function changeStateLogout()
    {
        console.log("changeStateLogout function")
        logoutTimeoutState = false
    }
    function displayOff()
    {
        if (displayOnStatus == true){
            rectangleBlack.visible = true
            displayOnStatus = false
            console.log('display off')
            var displayCmd = '{"menuID":"displayCmd","on":"false"}'
            qmlCommand(displayCmd)
        }
    }
    function displayOn()
    {
        if (myDisplayTimer.running){
            if (displayOnStatus == false){
                console.log('display on')
                var displayCmd = '{"menuID":"displayCmd","on":"true"}'
                qmlCommand(displayCmd)
                displayOnStatus = true
                rectangleBlack.visible = false
            }
        }
    }

    Timer {
        id: myDisplayTimer
        interval: displayTimeout
        running: true
        repeat: false
        onTriggered: displayOff()
        onRunningChanged: displayOn()
    }

    Timer {
        id: myLogoutTimer
        interval: logoutTimeout
        repeat: false
        onTriggered: {
            console.log("changeStateLogout ON")
            changeStateLogout()
        }
        onRunningChanged: {
            if (running){
                console.log("🔒 Logout timer started")
                logoutTimeoutState = true
            }
            else
                console.log("✅ Logout timer stopped/reset")
            // if (!interlock_logout){
            //     console.log("Timer started running:",interlock_logout)
            //     interlock_logout = true
            // }
            // else{
            //     console.log("before logoutTimeoutState=", logoutTimeoutState)
            //     logoutTimeoutState = true
            //     console.log("after logoutTimeoutState=", logoutTimeoutState)
            //     console.log("Timer stopped:",interlock_logout)
            // }
        }
    }

    Connections
    {
        target: MouseEventSpy
//        onMouseEventDetected:{
//            if (displayOnStatus == true)
//                myDisplayTimer.restart()
//        }
        //        onMouseEventDetected: {
        //            if (drawer_bottomBar.opened == false)
        //            {
        //                if (listView.currentIndex == 0)
        //                {
        //                    rectangle_bottomBar.visible = true
        //                    rectangle_bottomBarTimer2.restart()
        //                }
        //            }
        //            else{

        //            }
        //        }
    }


    Connections {
        target: listRole
        function onCountChanged() {       // << แบบใหม่
            computeHeader()
        }
        // หรือจะเขียนแบบฟังก์ชันก็ได้:
        // function onCountChanged() { computeHeader() }
    }

    Timer {
        id: rectangle_bottomBarTimer2
        interval: 5000
        running: false
        repeat: false
        onTriggered: {
            rectangle_bottomBar.visible = false
        }
    }
    Timer {
        id: rectangle_bottomBarTimer3
        interval: 5000
        running: true
        repeat: false
        onTriggered: {
            drawer_bottomBar.close()
        }
    }

    Rectangle {
        id: rectangle
        height: 45
        gradient: Gradient {
            GradientStop {
                position: 0
                color: "#f4f4f4"
            }

            GradientStop {
                position: 1
                color: "#cccccc"
            }
        }
        anchors.left: parent.left
        anchors.right: parent.right

        ToolButton {
            id: getscreenshot
            visible: true
            font.family: "Courier"
            opacity: 1

            anchors.centerIn: parent
            width: element.implicitWidth + 24
            height: parent.height

            z: 1
            hoverEnabled: true                       // <-- เปิดโฮเวอร์

            background: Rectangle {                  // ไฮไลต์ตอน hover/press
                anchors.fill: parent
                color: getscreenshot.down ? "#F6F6F6"
                      : getscreenshot.hovered ? "#10F6F6F6"
                      : "transparent"
                radius: 6
            }

            // hover callback
            onHoveredChanged: {
                console.log("getscreenshot hovered:", hovered)
            }

            // press/release callback
            onPressed: {
                element.opacity = 0.85
                console.log("getscreenshot pressed")
            }
            onReleased: {
                element.opacity = 1.0
                console.log("getscreenshot released")
            }

            onClicked: {
                window.getScreenshot()
                console.log("screenshots")
            }

            contentItem: Text {
                id: element
                color: "#000000"
                // color: "#ccffffff"
                text: headerText
                anchors.fill: parent
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                font.bold: true
                font.pixelSize: 20
                elide: Text.ElideRight
                wrapMode: Text.NoWrap
                anchors.margins: 8
            }
        }



        Text {
            id: clock
            x: 486
            y: 7
            width: 241
            color: "#000000"
            // color: "#ccffffff"
            text: dateTimeObject.dateTimeString
            anchors.rightMargin: 10
            anchors.right: parent.right
            anchors.bottomMargin: 0
            anchors.top: parent.top
            verticalAlignment: Text.AlignVCenter
            anchors.bottom: parent.bottom
            horizontalAlignment: Text.AlignRight
            font.pixelSize: 20
            font.bold: true
        }
        QtObject {
            id: dateTimeObject
            property var locale: Qt.locale()
            property date currentTime: new Date()
            property string timeString
            property string dateTimeString

            Component.onCompleted: {
                getCurrentDateTime.start()
            }
        }

        RowLayout {
            spacing: 0
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom


            ToolButton {
                id: backButton
                Layout.preferredHeight: 40
                Layout.fillHeight: false
                Layout.preferredWidth: 70

                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: backButton.down ? "#F6F6F6"
                          : backButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }

                contentItem: Image {
                    id: backButtonImage
                    opacity: 0.6
                    fillMode: Image.PreserveAspectFit
                    anchors.fill: parent
                    horizontalAlignment: Image.AlignHCenter
                    source: "images/ifzlogoWhite.png"
                    verticalAlignment: Image.AlignVCenter
                }
                onClicked: {
                    console.log("objectName stackView",stackView.currentItem.objectName,listView.currentIndex)
                    if (stackView.currentItem.objectName == "Home")
                    {
                        rectangle_bottomBarTimer3.stop()
                        listView.currentIndex = 0
                        drawer_bottomBar.open()
                    }
                    else
                    {
                        //                    stackView.pop()

                        if (stackView.currentItem.objectName == "Home")
                        {
                            listView.currentIndex = 0
                        }
                        else if (stackView.currentItem.objectName == "RolePage")
                        {
                            listView.currentIndex = 1
                        }
                        else if (stackView.currentItem.objectName == "Dashboard")
                        {
                            listView.currentIndex = 0
                        }
                        else if (stackView.currentItem.objectName == "Calibration")
                        {
                            listView.currentIndex = 1
                        }
                        else if (stackView.currentItem.objectName == "NetworkEdit")
                        {
                            listView.currentIndex = 1
                        }
                        else if (stackView.currentItem.objectName == "ScreenBlank")
                        {
                            listView.currentIndex = 1
                        }
                        else if (stackView.currentItem.objectName == "SNMPPage")
                        {
                            listView.currentIndex = 1
                        }
                        else if (stackView.currentItem.objectName == "WifiEdit")
                        {
                            listView.currentIndex = 1
                        }
                        else
                        {
                            listView.currentIndex -= 1
                        }
                    }
                }
            }

            ToolButton
            {
                id: menuButton
                Layout.fillHeight: false
                visible: listView.currentIndex != 0

                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: menuButton.down ? "#F6F6F6"
                          : menuButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    id: menuButtonPic
                    verticalAlignment: Image.AlignVCenter
                    fillMode: Image.PreserveAspectFit
                    horizontalAlignment: Image.AlignHCenter
                    anchors.fill: parent
                    source: "images/menu.png"
                    opacity: 0.6
                }
                Layout.preferredWidth: 70
                Layout.preferredHeight: 40
                onClicked:
                {
                    drawer_bottomBar.open()
                }
            }
            ToolButton
            {
                id: homeButton
                opacity: 0.6
                visible: listView.currentIndex != 0

                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: homeButton.down ? "#F6F6F6"
                          : homeButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Image {
                    id: homeButtonPic
                    fillMode: Image.PreserveAspectFit
                    source: "images/home_gray.png"
                }
                Layout.preferredWidth: 80
                Layout.preferredHeight: 50
                onClicked:
                {
                    listView.currentIndex = 0
                }
            }
            ToolButton {
                id: unitButton
                Layout.preferredHeight: 40
                Layout.preferredWidth: 70
                background: Rectangle {                  // ไฮไลต์ตอน hover/press
                    anchors.fill: parent
                    color: unitButton.down ? "#F6F6F6"
                          : unitButton.hovered ? "#10F6F6F6"
                          : "transparent"
                    radius: 6
                }
                contentItem: Label {
                    color: "#000000"
                    // color: "#ccffffff"
                    text: watt ? "Watt" : "dBm"
                    font.pointSize: 16
                    verticalAlignment: Image.AlignVCenter
                    anchors.fill: parent
                    horizontalAlignment: Image.AlignHCenter
                }
                onClicked: {
                    watt = (!watt)
                }
            }
        }

    }

    // helper: เลือก role ถอย/เดิน
    function stepRole(step) {
        if (!listRole || listRole.count <= 1) return
        var cur = checkCurrentRoleList(currentRoleIDSelected)
        if (cur < 1) cur = 1              // ข้าม "New Role" index 0
        var next = cur + step
        if (next < 1) next = listRole.count - 1
        if (next >= listRole.count) next = 1
        var roleId = listRole.get(next).index
        currentRoleIDSelected = roleId
        qmlCommand("{\"menuID\":\"selectedRole\", \"id\":"+ roleId +"}")
    }

    // ===== Bottom Navigation =====
    Rectangle {
        id: bottomNav
        visible: listView.currentIndex === 0
        height: 40
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        // color: "#FFFFFF"
        opacity: 1

        gradient: Gradient {
            GradientStop {
                position: 0
                color: "#f4f4f4"
            }

            GradientStop {
                position: 1
                color: "#cccccc"
            }
        }

        // // --- helper: เดิน role ไปหน้า/ถอย และยิง qmlCommand ---
        // function stepRole(step) {
        //     if (!listRole || listRole.count <= 1) return
        //     var cur = checkCurrentRoleList(currentRoleIDSelected)
        //     if (cur < 1) cur = 1                 // ข้าม "New Role" ที่ index 0
        //     var next = cur + step
        //     if (next < 1) next = listRole.count - 1
        //     if (next >= listRole.count) next = 1
        //     var roleId = listRole.get(next).index
        //     currentRoleIDSelected = roleId
        //     qmlCommand("{\"menuID\":\"selectedRole\", \"id\":" + roleId + "}")
        //     console.log("Role ->", next, listRole.get(next).name, "id:", roleId)
        // }

        RowLayout {
            anchors.fill: parent
            anchors.margins: 6
            spacing: 6

            // -------- ซ้าย (1/3) --------
            Item {
                Layout.preferredWidth: 1
                Layout.fillWidth: true
                Layout.fillHeight: true

                ToolButton {
                    anchors.fill: parent
                    hoverEnabled: true
                    background: Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: parent.down ? "#F6F6F6"
                              : parent.hovered ? "#10F6F6F6"
                              : "transparent"
                    }
                    contentItem: Text {
                        text: "\u25C0  Previous Role"   // ◀
                        color: "#000000"
                        font.pixelSize: 20
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        elide: Text.ElideRight
                    }
                    onClicked: stepRole(-1)
                }
            }

            // -------- กลาง (1/3) --------
            Item {
                Layout.preferredWidth: 1
                Layout.fillWidth: true
                Layout.fillHeight: true

                ToolButton {
                    id: stopBtn
                    anchors.fill: parent
                    hoverEnabled: true
                    property bool stopped: (typeof myDisplayTimer !== "undefined") ? !myDisplayTimer.running : false

                    background: Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: parent.down ? "#F6F6F6"
                              : parent.hovered ? "#10F6F6F6"
                              : "transparent"
                    }
                    contentItem: Image {
                        anchors.fill: parent
                        horizontalAlignment: Image.AlignHCenter
                        verticalAlignment: Image.AlignVCenter
                        fillMode: Image.PreserveAspectFit
                        source: "images/menu.png"
                        opacity: 0.6
                    }
                    onClicked: drawer_bottomBar.open()
                }
            }

            // -------- ขวา (1/3) --------
            Item {
                Layout.preferredWidth: 1
                Layout.fillWidth: true
                Layout.fillHeight: true

                ToolButton {
                    anchors.fill: parent
                    hoverEnabled: true
                    background: Rectangle {
                        anchors.fill: parent
                        radius: 8
                        color: parent.down ? "#F6F6F6"
                              : parent.hovered ? "#10F6F6F6"
                              : "transparent"
                    }
                    contentItem: Text {
                        text: "Next Role  \u25B6"       // ▶
                        color: "#000000"
                        font.pixelSize: 20
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        elide: Text.ElideRight
                    }
                    onClicked: stepRole(+1)
                }
            }
        }
    }

    ListModel
    {
        id: listmodel
        ListElement {index:0; source: "" }
        ListElement {index:1; source: "qrc:/ConfigPage.qml"; name:"ConfigPage" }
        ListElement {index:2; source: "qrc:/TransmitterPage.qml"; name:"SetupRadios" }
        ListElement {index:3; source: "qrc:/TransmitterAddEdit.qml"; name:"AddEditRadio" }
        ListElement {index:4; source: "qrc:/RolePage.qml"; name:"RolePage" }
        ListElement {index:5; source: "qrc:/RoleAddEdit.qml"; name:"RoleAddEdit" }
        ListElement {index:6; source: "qrc:/Dashboard.qml"; name:"Dashboard" }
        ListElement {index:7; source: "qrc:/Calibration.qml"; name:"Calibration" }
        ListElement {index:8; source: "qrc:/CalibrationEdit.qml"; name:"CalibrationEdit" }
        ListElement {index:9; source: "qrc:/NetworkEdit.qml"; name:"NetworkEdit" }
        ListElement {index:10; source: "qrc:/Dashboard2.qml"; name:"Dashboard" }
        ListElement {index:11; source: "qrc:/ScreenBlank.qml"; name:"ScreenBlank" }
        ListElement {index:12; source: "qrc:/SNMPPage.qml"; name:"SNMPPage" }
        ListElement {index:13; source: "qrc:/SNMPAddEdit.qml"; name:"SNMPAddEdit" }
        ListElement {index:14; source: "qrc:/WiFiScanList.qml"; name:"WifiEdit" }
        ListElement {index:15; source: "qrc:/WiFiConnect.qml"; name:"WiFiConnect" }
        ListElement {index:16; source: "qrc:/WiFiConnectInfo.qml"; name:"WiFiConnectInfo" }
    }

    ListModel {
        id: wlan0Address
        ListElement {index:1; value: "0.0.0.0"; titleName:"IP Address" }
        ListElement {index:2; value: "0.0.0.0"; titleName:"Netmark" }
        ListElement {index:3; value: "0.0.0.0"; titleName:"Gateway" }
        ListElement {index:4; value: "0.0.0.0"; titleName:"Primary DNS" }
        ListElement {index:5; value: "0.0.0.0"; titleName:"Secondary DNS" }
    }

    Rectangle {
        id: rectangleInputPanel
        width: window.width*0.7
        height: window.height*0.7
        color: "#00ffffff"
        anchors.horizontalCenterOffset: 0
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.top: parent.top
        z: 99

        InputPanel {
            id: inputPanel
            z: 99
            x: 0
            y: window.height
            width: rectangleInputPanel.width
            anchors.horizontalCenter: parent.horizontalCenter
            states: State {
                name: "visible"
                when: inputPanel.active
                PropertyChanges {
                    target: inputPanel
                    y: rectangleInputPanel.height - inputPanel.height
                }
            }
            transitions: Transition {
                from: ""
                to: "visible"
                reversible: true
                ParallelAnimation {
                    NumberAnimation {
                        properties: "y"
                        duration: 250
                        easing.type: Easing.InOutQuad
                    }
                }
            }
        }
    }

    ListModel
    {
        id: listMenuButton
        ListElement {index:1; source: "images/role.png"; name:"Role" }
        ListElement {index:0; source: "images/radioIcon.png"; name:"Power Sensor"  }
        ListElement {index:2; source: "images/Terminal.png"; name:"Rx Info" }
        // ListElement {index:3; source: "images/calibration.png"; name:"Calibration" }
        ListElement {index:4; source: "images/network.png"; name:"Network" }
        ListElement {index:5; source: "images/Wifi.png"; name:"Wifi" }
        ListElement {index:6; source: "images/display.png"; name:"Setting" }
    }

    ListModel {
        id: listOidCommand
        ListElement {index:0; source: "images/addTerminal.png"; name:"New Receiver"; nameShow:"Disable";freq:"1.1.1.1";rssi:"1.1.1.1";}
    }

    ListModel
    {
        id: listTransmitter
        ListElement {index:0; warning:false; alert:false; source: "images/newRadio.png"; name:"New Power Sensor"; nameShow:"Disable"; ipaddress:"000.000.000.000";maxWPower:50;warningWPower:50;warningVSWR:1.00;warningRssi:-90;alertWPower:50;alertVSWR:1.00;alertRssi:-90;interval:1;freq:109000000;receive_enable:0;receive_ipaddress:"000.000.000.000";oid:0;}
        //        ListElement {index:1; source: "images/radioIcon.png"; name:"Transmitter 1"; nameShow:"Transmitter 1"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:2; source: "images/radioIcon.png"; name:"Transmitter 2"; nameShow:"Transmitter 2"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:3; source: "images/radioIcon.png"; name:"Transmitter 3"; nameShow:"Transmitter 3"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:4; source: "images/radioIcon.png"; name:"Transmitter 4"; nameShow:"Transmitter 4"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:5; source: "images/radioIcon.png"; name:"Transmitter 5"; nameShow:"Transmitter 5"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:6; source: "images/radioIcon.png"; name:"Transmitter 6"; nameShow:"Transmitter 6"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:7; source: "images/radioIcon.png"; name:"Transmitter 7"; nameShow:"Transmitter 7"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:8; source: "images/radioIcon.png"; name:"Transmitter 8"; nameShow:"Transmitter 8"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:9; source: "images/radioIcon.png"; name:"Transmitter 9"; nameShow:"Transmitter 9"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:10; source: "images/radioIcon.png"; name:"Transmitter 10"; nameShow:"Transmitter 10"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:11; source: "images/radioIcon.png"; name:"Transmitter 11"; nameShow:"Transmitter 11"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:12; source: "images/radioIcon.png"; name:"Transmitter 12"; nameShow:"Transmitter 12"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:13; source: "images/radioIcon.png"; name:"Transmitter 13"; nameShow:"Transmitter 13"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:14; source: "images/radioIcon.png"; name:"Transmitter 14"; nameShow:"Transmitter 14"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:15; source: "images/radioIcon.png"; name:"Transmitter 15"; nameShow:"Transmitter 15"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:16; source: "images/radioIcon.png"; name:"Transmitter 16"; nameShow:"Transmitter 16"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:17; source: "images/radioIcon.png"; name:"Transmitter 17"; nameShow:"Transmitter 17"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
        //        ListElement {index:18; source: "images/radioIcon.png"; name:"Transmitter 18"; nameShow:"Transmitter 18"; ipaddress:"000.000.000.000";maxWPower:50;freq:109000000 }
    }

    ListModel
    {
        id: listRole
        ListElement {index:0; source: "images/newRoleIcon.png"; name:"New Role";txId1:0;txId2:0;txId3:0;txId4:0;txId5:0;txId6:0;txId7:0;txId8:0;txId9:0;txId10:0;txId11:0;txId12:0;txId13:0;txId14:0;txId15:0;txId16:0;rs232Id1:false;rs232Id2:false}
        //        ListElement {index:1; source: "images/role.png"; name:"Role 1";}
        //        ListElement {index:2; source: "images/role.png"; name:"Role 2";}
        //        ListElement {index:3; source: "images/role.png"; name:"Role 3";}
    }

    ListModel
    {
        id: listRoleConfig
        ListElement {index:0; source: "images/role.png";  name:" 1"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:1; source: "images/role.png";  name:" 2"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:2; source: "images/role.png";  name:" 3"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:3; source: "images/role.png";  name:" 4"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:4; source: "images/role.png";  name:" 5"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:5; source: "images/role.png";  name:" 6"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:6; source: "images/role.png";  name:" 7"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:7; source: "images/role.png";  name:" 8"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:8; source: "images/role.png";  name:" 9"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:9; source: "images/role.png";  name:"10"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:10; source: "images/role.png"; name:"11"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:11; source: "images/role.png"; name:"12"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:12; source: "images/role.png"; name:"13"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:13; source: "images/role.png"; name:"14"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:14; source: "images/role.png"; name:"15"; currentTxID:0; txIdSelected:0; rs232On:false}
        ListElement {index:15; source: "images/role.png"; name:"16"; currentTxID:0; txIdSelected:0; rs232On:false}
    }

    ListModel {
        id:wifiScanList
        property string list_ESSID: ""
        property string list_password: ""
        property string list_BitRates: ""
        property bool list_Encryptionkey: false
        property bool list_connected: false
        property real list_Signallevel: 0
    }

    ListView {
        id: listView
        currentIndex: 0
        onCurrentIndexChanged: {
            if (!((currentIndex == 0) || (currentIndex == -1)))
            {
                stackView.push(listmodel.get(currentIndex).source)
                stackView.currentItem.objectName=listmodel.get(currentIndex).name
                backButtonImage.source = "images/back.png"
                drawer_bottomBar.dragMargin = 0
            }
            else if (currentIndex == 0)
            {
//                drawer_bottomBar.dragMargin = 50
                stackView.pop(null)
                stackView.currentItem.objectName="Home"
                backButtonImage.source = "images/ifzlogoWhite.png"
            }
            else
            {
                drawer_bottomBar.dragMargin = 0
                backButtonImage.source = "images/back.png"
            }
        }
        model: listmodel
    }


    StackView {
        id: stackView
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: rectangle.bottom      // ด้านบนชี้จากแถบบน
        anchors.bottom: bottomNav.top      // ด้านล่างชี้ขึ้นมาชนแถบล่าง
        initialItem: HomeDisplay {
            id: homeTRX
            objectName: "Home"
        }
    }

//    Settings {
//        id: settings
//        property string style: "Material"
//    }

    //    RFMonItem {
    //        height: parent.height/2
    //        width: parent.width/3
    //    }

    Timer {
        id: rectangle_bottomBarTimer
        interval: 500
        running: false
        repeat: false
        onTriggered: {
            if (listView.currentIndex == 0){
                rectangle_bottomBar.visible = true
                rectangle_bottomBarTimer2.restart()
            }
        }
    }

    ListModel {
        id: listTx
        property real txIndex: 0
        property real fwdPowerWatt: 0
        property real fwdPowerDB: 0
        property real maxFwdPowerWatt: 0
        property real maxFwdPowerDB: 0
        property real rwdPowerWatt: 0
        property real rwdPowerDB: 0
        property real maxRwdPowerWatt: 0
        property real maxRwdPowerDB: 0
        property real fwdVoltage: 0
        property real rwdVoltage: 0
        property real vswr: 1
        property bool connectionStatus: false
        property string stationName: ""
        property real frequency: 0
        property real databaseId: 0
        property var dataLogger: []
        property bool insertDataLogger: false
        property var lineSeries1: []
        property var lineSeries2: []
        property var lineSeries3: []
        property var lineSeriesRSSI: []
        property var lineSeriesVSWR: []
        property bool insertLineSeries: false
        property bool insertLineRSSI: false
        property var calLowVoltage: 0.0
        property var calHighVoltage: 0.0
        property var calLowPower: 0.0
        property var calHighPower: 0.0
        property var calRwdOffset: 0.0

        property real rssiPower: -130
        property real mrssi: 0.00
        property real radioTemp: 0
        property int targetPower: 0
        property bool radioConnected: false
        property bool busy: false
        property bool txOn: false
        property int mchSEL: 0
        property int sqlLevel: 0
        property string setRFPWR: ""
        property string thermoText: ""
        property string ttyDev: ""

        property bool warningRssiInterlock: false
        property bool alertRssiInterlock: false
        property bool warningVSWRInterlock: false
        property bool alertVSWRInterlock: false
        property bool warningPowerInterlock: false
        property bool alertPowerInterlock: false

        property real warningRssi: 0
        property real alertRssi: 0
        property real warningVSWR: 0
        property real alertVSWR: 0
        property real warningPower: 0
        property real alertPower: 0
    }

    Dialog {
        id: contentDialog
        width: window.width/2.5
        height: window.height/2.5
        standardButtons: Dialog.NoButton
        contentItem : PowerDialog {
            width: window.width/2.5
            height: window.height/2.5
        }
    }

    Drawer {
        id: drawer_bottomBar
        width: parent.width
        height: parent.height*0.15
        implicitWidth: 10
        dim: false
        modal: true
        clip: false
        dragMargin: 0
        edge: Qt.BottomEdge
        background: Rectangle {
            color: "#00000000"
        }
        BottomBar
        {
            id: bottomBar
            width: parent.width
            height: parent.height
            homeButton.onClicked: {
                drawer_bottomBar.close()
                stackView.pop(null)
                listView.currentIndex = 0
            }

            settingButton.onClicked: {
                drawer_bottomBar.close()
                if (listView.currentIndex != 1){
                    //                    stackView.pop(null)
                    listView.currentIndex = 1
                }
            }
            displayButton.onClicked: {
                drawer_bottomBar.close()
                displayOff()
            }
            powerButton.onClicked: {
                drawer_bottomBar.close()
                contentDialog.open()
            }
        }
        onAboutToShow:  {
            rectangle_bottomBar.visible = false
            rectangle_bottomBarTimer3.restart()
        }
        onAboutToHide: {
            rectangle_bottomBarTimer.start()
        }

        onOpenedChanged:
        {
            if (drawer_bottomBar.opened)
            {
                rectangle_bottomBar.visible = false
            }
            else
            {

            }
        }
    }

    Rectangle {
        id: rectangle_bottomBar
        y: 424
        height: 5
        color: "#ffffff"
        radius: 2
        border.color: "#ffffff"
        opacity: 0.15
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 215
        anchors.right: parent.right
        anchors.rightMargin: 215
    }


    ToolButton {
        id: rectangle_bottomBar2
        visible: rectangle_bottomBar.visible & listView.currentIndex == 0
        width: 60
        height: 60
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 30
        anchors.right: parent.right
        anchors.rightMargin: 15
        contentItem: Rectangle {
            anchors.fill: parent
            color: "#ffffff"
            radius: 30
            border.color: "#ffffff"
            opacity: 0.35
            Text {
                id: element1
                color: "#ffffff"
                text: qsTr("MENU")
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                anchors.fill: parent
                font.pixelSize: 18
            }
        }
        onClicked: {
            rectangle_bottomBarTimer3.stop()
            drawer_bottomBar.open()
        }
    }

    Rectangle {
        id: rectangleBlack
        color: "#000000"
        anchors.fill: parent
        visible: false
        z: 2
        MouseArea {
            anchors.fill: parent
            onClicked: myDisplayTimer.restart()
        }
    }
}
























































