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
    width: 1024
    height: 600
    title: qsTr("Tabs")
    property string colorPink : "#E91E63"
    property bool featureWifi: iviewFeatures.wifi === true
    property bool featureHotspot: iviewFeatures.hotspot === true
    property bool feature5g: iviewFeatures.cellular5g === true


    FontLoader { id: k2d; source: "qrc:/fonts/K2D-Light.ttf" }
    FontLoader { id: prompt; source: "qrc:/fonts/Prompt-ThinItalic.ttf" }
    // เลือกเป็นดีฟอลต์ทั้งหน้าต่าง
    font.family: k2d.name
    font.pixelSize: 10          // หรือ pointSize: 9–10
    property string uiFamily: k2d.name         // "Kanit", "IBM Plex Sans Thai", "K2D", "Prompt"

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
    signal hotspotStateChanged(bool on)
    signal wifiStateChanged(bool on)
    signal roleDataUpdated(int id)
    signal oidCommandUpdated(int id)
    signal setLocation(string location)
    signal updateNTPServer(string ntpServer)

    property string currentTimeZone: ""
    property string currentNTPServer: ""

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

    property alias locationModelRef: locationModel
    property int count: locationModel.count

    property var locationList: [
        "Select location",
        "CET",
        "CST6CDT",
        "Cuba",
        "EET",
        "Egypt",
        "Eire",
        "EST",
        "EST5EDT",
        "Factory",
        "GB",
        "GMT",
        "Hongkong",
        "HST",
        "Iceland",
        "Iran",
        "Israel",
        "Jamaica",
        "Japan",
        "Kwajalein",
        "Libya",
        "MET",
        "MST",
        "MST7MDT",
        "Navajo",
        "NZ",
        "NZ-CHAT",
        "Poland",
        "Portugal",
        "PRC",
        "PST8PDT",
        "ROC",
        "ROK",
        "Singapore",
        "Turkey",
        "UCT",
        "UTC",
        "W-SU",
        "WET",
        "Africa/Abidjan",
        "Africa/Accra",
        "Africa/Addis_Ababa",
        "Africa/Algiers",
        "Africa/Asmara",
        "Africa/Asmera",
        "Africa/Bamako",
        "Africa/Bangui",
        "Africa/Banjul",
        "Africa/Bissau",
        "Africa/Blantyre",
        "Africa/Brazzaville",
        "Africa/Bujumbura",
        "Africa/Cairo",
        "Africa/Casablanca",
        "Africa/Ceuta",
        "Africa/Conakry",
        "Africa/Dakar",
        "Africa/Dar_es_Salaam",
        "Africa/Djibouti",
        "Africa/Douala",
        "Africa/El_Aaiun",
        "Africa/Freetown",
        "Africa/Gaborone",
        "Africa/Harare",
        "Africa/Johannesburg",
        "Africa/Juba",
        "Africa/Kampala",
        "Africa/Khartoum",
        "Africa/Kigali",
        "Africa/Kinshasa",
        "Africa/Lagos",
        "Africa/Libreville",
        "Africa/Lome",
        "Africa/Luanda",
        "Africa/Lubumbashi",
        "Africa/Lusaka",
        "Africa/Malabo",
        "Africa/Maputo",
        "Africa/Maseru",
        "Africa/Mbabane",
        "Africa/Mogadishu",
        "Africa/Monrovia",
        "Africa/Nairobi",
        "Africa/Ndjamena",
        "Africa/Niamey",
        "Africa/Nouakchott",
        "Africa/Ouagadougou",
        "Africa/Porto-Novo",
        "Africa/Sao_Tome",
        "Africa/Timbuktu",
        "Africa/Tripoli",
        "Africa/Tunis",
        "Africa/Windhoek",
        "America/Adak",
        "America/Anchorage",
        "America/Anguilla",
        "America/Antigua",
        "America/Araguaina",
        "America/Aruba",
        "America/Asuncion",
        "America/Atikokan",
        "America/Atka",
        "America/Bahia",
        "America/Bahia_Banderas",
        "America/Barbados",
        "America/Belem",
        "America/Belize",
        "America/Blanc-Sablon",
        "America/Boa_Vista",
        "America/Bogota",
        "America/Boise",
        "America/Buenos_Aires",
        "America/Cambridge_Bay",
        "America/Campo_Grande",
        "America/Cancun",
        "America/Caracas",
        "America/Catamarca",
        "America/Cayenne",
        "America/Cayman",
        "America/Chicago",
        "America/Chihuahua",
        "America/Coral_Harbour",
        "America/Cordoba",
        "America/Costa_Rica",
        "America/Creston",
        "America/Cuiaba",
        "America/Curacao",
        "America/Danmarkshavn",
        "America/Dawson",
        "America/Dawson_Creek",
        "America/Denver",
        "America/Detroit",
        "America/Dominica",
        "America/Edmonton",
        "America/Eirunepe",
        "America/El_Salvador",
        "America/Ensenada",
        "America/Fort_Nelson",
        "America/Fort_Wayne",
        "America/Fortaleza",
        "America/Glace_Bay",
        "America/Godthab",
        "America/Goose_Bay",
        "America/Grand_Turk",
        "America/Grenada",
        "America/Guadeloupe",
        "America/Guatemala",
        "America/Guayaquil",
        "America/Guyana",
        "America/Halifax",
        "America/Havana",
        "America/Hermosillo",
        "America/Indianapolis",
        "America/Inuvik",
        "America/Iqaluit",
        "America/Jamaica",
        "America/Jujuy",
        "America/Juneau",
        "America/Knox_IN",
        "America/Kralendijk",
        "America/La_Paz",
        "America/Lima",
        "America/Los_Angeles",
        "America/Louisville",
        "America/Lower_Princes",
        "America/Maceio",
        "America/Managua",
        "America/Manaus",
        "America/Marigot",
        "America/Martinique",
        "America/Matamoros",
        "America/Mazatlan",
        "America/Mendoza",
        "America/Menominee",
        "America/Merida",
        "America/Metlakatla",
        "America/Mexico_City",
        "America/Miquelon",
        "America/Moncton",
        "America/Monterrey",
        "America/Montevideo",
        "America/Montreal",
        "America/Montserrat",
        "America/Nassau",
        "America/New_York",
        "America/Nipigon",
        "America/Nome",
        "America/Noronha",
        "America/Ojinaga",
        "America/Panama",
        "America/Pangnirtung",
        "America/Paramaribo",
        "America/Phoenix",
        "America/Port_of_Spain",
        "America/Port-au-Prince",
        "America/Porto_Acre",
        "America/Porto_Velho",
        "America/Puerto_Rico",
        "America/Punta_Arenas",
        "America/Rainy_River",
        "America/Rankin_Inlet",
        "America/Recife",
        "America/Regina",
        "America/Resolute",
        "America/Rio_Branco",
        "America/Rosario",
        "America/Santa_Isabel",
        "America/Santarem",
        "America/Santiago",
        "America/Santo_Domingo",
        "America/Sao_Paulo",
        "America/Scoresbysund",
        "America/Shiprock",
        "America/Sitka",
        "America/St_Barthelemy",
        "America/St_Johns",
        "America/St_Kitts",
        "America/St_Lucia",
        "America/St_Thomas",
        "America/St_Vincent",
        "America/Swift_Current",
        "America/Tegucigalpa",
        "America/Thule",
        "America/Thunder_Bay",
        "America/Tijuana",
        "America/Toronto",
        "America/Tortola",
        "America/Vancouver",
        "America/Virgin",
        "America/Whitehorse",
        "America/Winnipeg",
        "America/Yakutat",
        "America/Yellowknife",
        "Antarctica/Casey",
        "Antarctica/Davis",
        "Antarctica/DumontDUrville",
        "Antarctica/Macquarie",
        "Antarctica/Mawson",
        "Antarctica/McMurdo",
        "Antarctica/Palmer",
        "Antarctica/Rothera",
        "Antarctica/South_Pole",
        "Antarctica/Syowa",
        "Antarctica/Troll",
        "Antarctica/Vostok",
        "Arctic/Longyearbyen",
        "Asia/Aden",
        "Asia/Almaty",
        "Asia/Amman",
        "Asia/Anadyr",
        "Asia/Aqtau",
        "Asia/Aqtobe",
        "Asia/Ashgabat",
        "Asia/Ashkhabad",
        "Asia/Atyrau",
        "Asia/Baghdad",
        "Asia/Bahrain",
        "Asia/Baku",
        "Asia/Bangkok",
        "Asia/Barnaul",
        "Asia/Beirut",
        "Asia/Bishkek",
        "Asia/Brunei",
        "Asia/Calcutta",
        "Asia/Chita",
        "Asia/Choibalsan",
        "Asia/Chongqing",
        "Asia/Chungking",
        "Asia/Colombo",
        "Asia/Dacca",
        "Asia/Damascus",
        "Asia/Dhaka",
        "Asia/Dili",
        "Asia/Dubai",
        "Asia/Dushanbe",
        "Asia/Famagusta",
        "Asia/Gaza",
        "Asia/Harbin",
        "Asia/Hebron",
        "Asia/Ho_Chi_Minh",
        "Asia/Hong_Kong",
        "Asia/Hovd",
        "Asia/Irkutsk",
        "Asia/Istanbul",
        "Asia/Jakarta",
        "Asia/Jayapura",
        "Asia/Jerusalem",
        "Asia/Kabul",
        "Asia/Kamchatka",
        "Asia/Karachi",
        "Asia/Kashgar",
        "Asia/Kathmandu",
        "Asia/Katmandu",
        "Asia/Khandyga",
        "Asia/Kolkata",
        "Asia/Krasnoyarsk",
        "Asia/Kuala_Lumpur",
        "Asia/Kuching",
        "Asia/Kuwait",
        "Asia/Macao",
        "Asia/Macau",
        "Asia/Magadan",
        "Asia/Makassar",
        "Asia/Manila",
        "Asia/Muscat",
        "Asia/Nicosia",
        "Asia/Novokuznetsk",
        "Asia/Novosibirsk",
        "Asia/Omsk",
        "Asia/Oral",
        "Asia/Phnom_Penh",
        "Asia/Pontianak",
        "Asia/Pyongyang",
        "Asia/Qatar",
        "Asia/Qostanay",
        "Asia/Qyzylorda",
        "Asia/Rangoon",
        "Asia/Riyadh",
        "Asia/Saigon",
        "Asia/Sakhalin",
        "Asia/Samarkand",
        "Asia/Seoul",
        "Asia/Shanghai",
        "Asia/Singapore",
        "Asia/Srednekolymsk",
        "Asia/Taipei",
        "Asia/Tashkent",
        "Asia/Tbilisi",
        "Asia/Tehran",
        "Asia/Tel_Aviv",
        "Asia/Thimbu",
        "Asia/Thimphu",
        "Asia/Tokyo",
        "Asia/Tomsk",
        "Asia/Ujung_Pandang",
        "Asia/Ulaanbaatar",
        "Asia/Ulan_Bator",
        "Asia/Urumqi",
        "Asia/Ust-Nera",
        "Asia/Vientiane",
        "Asia/Vladivostok",
        "Asia/Yakutsk",
        "Asia/Yangon",
        "Asia/Yekaterinburg",
        "Asia/Yerevan",
        "Atlantic/Azores",
        "Atlantic/Bermuda",
        "Atlantic/Canary",
        "Atlantic/Cape_Verde",
        "Atlantic/Faeroe",
        "Atlantic/Faroe",
        "Atlantic/Jan_Mayen",
        "Atlantic/Madeira",
        "Atlantic/Reykjavik",
        "Atlantic/South_Georgia",
        "Atlantic/St_Helena",
        "Atlantic/Stanley",
        "Australia/ACT",
        "Australia/Adelaide",
        "Australia/Brisbane",
        "Australia/Broken_Hill",
        "Australia/Canberra",
        "Australia/Currie",
        "Australia/Darwin",
        "Australia/Eucla",
        "Australia/Hobart",
        "Australia/LHI",
        "Australia/Lindeman",
        "Australia/Lord_Howe",
        "Australia/Melbourne",
        "Australia/North",
        "Australia/NSW",
        "Australia/Perth",
        "Australia/Queensland",
        "Australia/South",
        "Australia/Sydney",
        "Australia/Tasmania",
        "Australia/Victoria",
        "Australia/West",
        "Australia/Yancowinna",
        "Brazil/Acre",
        "Brazil/DeNoronha",
        "Brazil/East",
        "Brazil/West",
        "Canada/Atlantic",
        "Canada/Central",
        "Canada/Eastern",
        "Canada/Mountain",
        "Canada/Newfoundland",
        "Canada/Pacific",
        "Canada/Saskatchewan",
        "Canada/Yukon",
        "Chile/Continental",
        "Chile/EasterIsland",
        "Etc/GMT",
        "Etc/GMT-0",
        "Etc/GMT-1",
        "Etc/GMT-10",
        "Etc/GMT-11",
        "Etc/GMT-12",
        "Etc/GMT-13",
        "Etc/GMT-14",
        "Etc/GMT-2",
        "Etc/GMT-3",
        "Etc/GMT-4",
        "Etc/GMT-5",
        "Etc/GMT-6",
        "Etc/GMT-7",
        "Etc/GMT-8",
        "Etc/GMT-9",
        "Etc/GMT+0",
        "Etc/GMT+1",
        "Etc/GMT+10",
        "Etc/GMT+11",
        "Etc/GMT+12",
        "Etc/GMT+2",
        "Etc/GMT+3",
        "Etc/GMT+4",
        "Etc/GMT+5",
        "Etc/GMT+6",
        "Etc/GMT+7",
        "Etc/GMT+8",
        "Etc/GMT+9",
        "Etc/GMT0",
        "Etc/Greenwich",
        "Etc/UCT",
        "Etc/Universal",
        "Etc/UTC",
        "Etc/Zulu",
        "Europe/Amsterdam",
        "Europe/Andorra",
        "Europe/Astrakhan",
        "Europe/Athens",
        "Europe/Belfast",
        "Europe/Belgrade",
        "Europe/Berlin",
        "Europe/Bratislava",
        "Europe/Brussels",
        "Europe/Bucharest",
        "Europe/Budapest",
        "Europe/Busingen",
        "Europe/Chisinau",
        "Europe/Copenhagen",
        "Europe/Dublin",
        "Europe/Gibraltar",
        "Europe/Guernsey",
        "Europe/Helsinki",
        "Europe/Isle_of_Man",
        "Europe/Istanbul",
        "Europe/Jersey",
        "Europe/Kaliningrad",
        "Europe/Kiev",
        "Europe/Kirov",
        "Europe/Lisbon",
        "Europe/Ljubljana",
        "Europe/London",
        "Europe/Luxembourg",
        "Europe/Madrid",
        "Europe/Malta",
        "Europe/Mariehamn",
        "Europe/Minsk",
        "Europe/Monaco",
        "Europe/Moscow",
        "Europe/Nicosia",
        "Europe/Oslo",
        "Europe/Paris",
        "Europe/Podgorica",
        "Europe/Prague",
        "Europe/Riga",
        "Europe/Rome",
        "Europe/Samara",
        "Europe/San_Marino",
        "Europe/Sarajevo",
        "Europe/Saratov",
        "Europe/Simferopol",
        "Europe/Skopje",
        "Europe/Sofia",
        "Europe/Stockholm",
        "Europe/Tallinn",
        "Europe/Tirane",
        "Europe/Tiraspol",
        "Europe/Ulyanovsk",
        "Europe/Uzhgorod",
        "Europe/Vaduz",
        "Europe/Vatican",
        "Europe/Vienna",
        "Europe/Vilnius",
        "Europe/Volgograd",
        "Europe/Warsaw",
        "Europe/Zagreb",
        "Europe/Zaporozhye",
        "Europe/Zurich",
        "Indian/Antananarivo",
        "Indian/Chagos",
        "Indian/Christmas",
        "Indian/Cocos",
        "Indian/Comoro",
        "Indian/Kerguelen",
        "Indian/Mahe",
        "Indian/Maldives",
        "Indian/Mauritius",
        "Indian/Mayotte",
        "Indian/Reunion",
        "Mexico/BajaNorte",
        "Mexico/BajaSur",
        "Mexico/General",
        "Pacific/Apia",
        "Pacific/Auckland",
        "Pacific/Bougainville",
        "Pacific/Chatham",
        "Pacific/Chuuk",
        "Pacific/Easter",
        "Pacific/Efate",
        "Pacific/Enderbury",
        "Pacific/Fakaofo",
        "Pacific/Fiji",
        "Pacific/Funafuti",
        "Pacific/Galapagos",
        "Pacific/Gambier",
        "Pacific/Guadalcanal",
        "Pacific/Guam",
        "Pacific/Honolulu",
        "Pacific/Johnston",
        "Pacific/Kiritimati",
        "Pacific/Kosrae",
        "Pacific/Kwajalein",
        "Pacific/Majuro",
        "Pacific/Marquesas",
        "Pacific/Midway",
        "Pacific/Nauru",
        "Pacific/Niue",
        "Pacific/Norfolk",
        "Pacific/Noumea",
        "Pacific/Pago_Pago",
        "Pacific/Palau",
        "Pacific/Pitcairn",
        "Pacific/Pohnpei",
        "Pacific/Ponape",
        "Pacific/Port_Moresby",
        "Pacific/Rarotonga",
        "Pacific/Saipan",
        "Pacific/Samoa",
        "Pacific/Tahiti",
        "Pacific/Tarawa",
        "Pacific/Tongatapu",
        "Pacific/Truk",
        "Pacific/Wake",
        "Pacific/Wallis",
        "Pacific/Yap",
        "posix/CET",
        "posix/CST6CDT",
        "posix/Cuba",
        "posix/EET",
        "posix/Egypt",
        "posix/Eire",
        "posix/EST",
        "posix/EST5EDT",
        "posix/Factory",
        "posix/GB",
        "posix/GB-Eire",
        "posix/GMT",
        "posix/GMT-0",
        "posix/GMT+0",
        "posix/GMT0",
        "posix/Greenwich",
        "posix/Hongkong",
        "posix/HST",
        "posix/Iceland",
        "posix/Iran",
        "posix/Israel",
        "posix/Jamaica",
        "posix/Japan",
        "posix/Kwajalein",
        "posix/Libya",
        "posix/MET",
        "posix/MST",
        "posix/MST7MDT",
        "posix/Navajo",
        "posix/NZ",
        "posix/NZ-CHAT",
        "posix/Poland",
        "posix/Portugal",
        "posix/PRC",
        "posix/PST8PDT",
        "posix/ROC",
        "posix/ROK",
        "posix/Singapore",
        "posix/Turkey",
        "posix/UCT",
        "posix/Universal",
        "posix/UTC",
        "posix/W-SU",
        "posix/WET",
        "posix/Zulu",
        "right/CET",
        "right/CST6CDT",
        "right/Cuba",
        "right/EET",
        "right/Egypt",
        "right/Eire",
        "right/EST",
        "right/EST5EDT",
        "right/Factory",
        "right/GB",
        "right/GB-Eire",
        "right/GMT",
        "right/GMT-0",
        "right/GMT+0",
        "right/GMT0",
        "right/Greenwich",
        "right/Hongkong",
        "right/HST",
        "right/Iceland",
        "right/Iran",
        "right/Israel",
        "right/Jamaica",
        "right/Japan",
        "right/Kwajalein",
        "right/Libya",
        "right/MET",
        "right/MST",
        "right/MST7MDT",
        "right/Navajo",
        "right/NZ",
        "right/NZ-CHAT",
        "right/Poland",
        "right/Portugal",
        "right/PRC",
        "right/PST8PDT",
        "right/ROC",
        "right/ROK",
        "right/Singapore",
        "right/Turkey",
        "right/UCT",
        "right/Universal",
        "right/UTC",
        "right/W-SU",
        "right/WET",
        "right/Zulu",
        "SystemV/AST4",
        "SystemV/AST4ADT",
        "SystemV/CST6",
        "SystemV/CST6CDT",
        "SystemV/EST5",
        "SystemV/EST5EDT",
        "SystemV/HST10",
        "SystemV/MST7",
        "SystemV/MST7MDT",
        "SystemV/PST8",
        "SystemV/PST8PDT",
        "SystemV/YST9",
        "SystemV/YST9YDT",
        "US/Alaska",
        "US/Aleutian",
        "US/Arizona",
        "US/Central",
        "US/East-Indiana",
        "US/Eastern",
        "US/Hawaii",
        "US/Indiana-Starke",
        "US/Michigan",
        "US/Mountain",
        "US/Pacific",
        "US/Pacific-New",
        "US/Samoa"
    ]

    ListModel {
        id: locationModel
    }

    function reloadLocationModel() {
        locationModel.clear()

        for (var i = 0; i < locationList.length; i++) {
            locationModel.append({
                "index": i,
                "name": locationList[i],
                "value": locationList[i]
            })
        }
    }

    function findIndexByValue(value) {
        for (var i = 0; i < locationModel.count; i++) {
            if (locationModel.get(i).value === value) {
                return i
            }
        }

        return -1
    }

    function valueAt(row) {
        if (row < 0 || row >= locationModel.count) {
            return ""
        }

        return locationModel.get(row).value
    }

    function isWifiPageIndex(pageIndex) {
        return pageIndex === 14 || pageIndex === 15 || pageIndex === 16
    }

    function isPageEnabledByFeature(pageIndex) {
        if (isWifiPageIndex(pageIndex) && !featureWifi) {
            return false
        }
        return true
    }

    function rebuildConfigMenu() {
        listMenuButton.clear()
        listMenuButton.append({"index": 1, "source": "images/role.png", "name": "Site"})
        listMenuButton.append({"index": 0, "source": "images/radioIcon.png", "name": "Power Sensor"})
        listMenuButton.append({"index": 2, "source": "images/Terminal.png", "name": "RX SNMP Info"})
        listMenuButton.append({"index": 4, "source": "images/network.png", "name": "Network"})

        if (featureWifi) {
            listMenuButton.append({"index": 5, "source": "images/Wifi.png", "name": "Wifi"})
        }

        // 5G feature flag is already exposed to QML for future use.
        // This archive currently has no 5G page/icon, so no 5G menu is added yet.

        listMenuButton.append({"index": 6, "source": "images/display.png", "name": "Settings"})
    }

    Component.onCompleted: {
        rebuildConfigMenu()
        qmlCommand("{\"menuID\":\"getSystemPage\"}")
        drawer_bottomBar.open()
        computeHeader()
        reloadLocationModel()
    }

    onCurrentRoleIDSelectedChanged: computeHeader()
//    function displayOff()
//    {
//        console.log('display off')
//        qmlCommand("{\"menuID\":\"offBacklight\"}")
//        rectangleOverlay.opacity = 1
//        contentDialog.close()
//    }

    function setHotspotState(on) {
        if (curHotspotOn !== on) {
            curHotspotOn = on
            hotspotStateChanged(on)
            curWifiOn = false
            wifiStateChanged(curWifiOn)
        }

        if (on && curWifiOn !== false) {
            curWifiOn = false
            wifiStateChanged(false)
        }
    }

    function setWifiState(on) {
        if (curWifiOn !== on) {
            curWifiOn = on
            wifiStateChanged(on)
            curHotspotOn = false
            hotspotStateChanged(curHotspotOn)
        }

        if (on && curHotspotOn !== false) {
            curHotspotOn = false
            hotspotStateChanged(false)
        }
    }

    function computeHeader() {
        try {
            var idx = checkCurrentRoleList(currentRoleIDSelected)   // map roleID -> index ใน listRole
            var name = ""
            if (idx >= 0) {
                var it = listRole.get(idx)
                name = (it && it.name) ? String(it.name) : ""
            }
            headerText = name ? ("iView — Site " + name) : "iView"
            console.log("computeHeader idx:", idx)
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
        // console.log("updateRadioData",s)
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
        // console.log("append JsonObject.rssi",JsonObject.frequency)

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
        console.log("checkTransmitterList << countIndex " << TransmitterID)
        var countIndex
        for (countIndex = 0; countIndex < listTransmitter.count; countIndex++){
            var index = listTransmitter.get(countIndex).index
            console.log("index << " << index << " countIndex << " << countIndex)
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
        console.log("updateTransmitterData <<", TransmitterID, " listIndex << ", listIndex, " JsonObject.oid <<", JsonObject.oid, ">>")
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
        console.log("appendTransmitterData TransmitterID index",TransmitterID, JsonObject.index)
        console.log("appendTransmitterData(JsonObject) <<", TransmitterID, " JsonObject <<", JsonObject, ">>")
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
                console.log("JsonObject =", JSON.stringify(JsonObject))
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
                console.log("[Main] emit roleDataUpdated", RoleID)
                roleDataUpdated(RoleID)
            }
        }
    }

    function updateOidCommand(JsonObject)
    {
        var RoleID = parseInt(JsonObject.id)
        var listIndex = checkCurrentOidCommand(RoleID)

        if (listIndex >= 0) {
            if (JsonObject.visible === 0 || JsonObject.visible === false) {
                listOidCommand.remove(listIndex)
            } else {
                var oidFrequency  = getOidFrequency(JsonObject)
                var oidRssi       = getOidRssi(JsonObject)
                var oidStatus     = getOidStatus(JsonObject)
                var oidSqlLevel   = getOidSqlLevel(JsonObject)
                var snmpCommunity = getSnmpCommunity(JsonObject)
                var snmpPort      = getSnmpPort(JsonObject)
                var pollInterval  = getPollInterval(JsonObject)

                console.log("updateOidCommand:", RoleID, JSON.stringify(JsonObject))

                listOidCommand.setProperty(listIndex, "index", RoleID)
                listOidCommand.setProperty(listIndex, "name", valueOr(JsonObject.name, ""))
                listOidCommand.setProperty(listIndex, "freq", oidFrequency)          // alias เดิม
                listOidCommand.setProperty(listIndex, "rssi", oidRssi)               // alias เดิม
                listOidCommand.setProperty(listIndex, "hasRxRadio", valueOr(JsonObject.hasRxRadio, false))
                listOidCommand.setProperty(listIndex, "ip", valueOr(JsonObject.ip, ""))
                listOidCommand.setProperty(listIndex, "oidStatus", oidStatus)
                listOidCommand.setProperty(listIndex, "oidSqlLevel", oidSqlLevel)
                listOidCommand.setProperty(listIndex, "snmpCommunity", snmpCommunity)
                listOidCommand.setProperty(listIndex, "snmpPort", snmpPort)
                listOidCommand.setProperty(listIndex, "pollInterval", pollInterval)
                listOidCommand.setProperty(listIndex, "visible", valueOr(JsonObject.visible, true))
                listOidCommand.setProperty(listIndex, "source", "images/Terminal.png")
                console.log("[Main] emit oidCommandUpdated", RoleID)
                oidCommandUpdated(RoleID)
            }
        }
    }

    function valueOr(v, def) {
        return (v === undefined || v === null) ? def : v
    }

    function getOidFrequency(obj) {
        return valueOr(obj.oidFrequency, valueOr(obj.freq, ""))
    }

    function getOidRssi(obj) {
        return valueOr(obj.oidRssi, valueOr(obj.rssi, ""))
    }

    function getOidStatus(obj) {
        return valueOr(obj.oidStatus, valueOr(obj.oidRadioStatus, ""))
    }

    function getOidSqlLevel(obj) {
        return valueOr(obj.oidSqlLevel, valueOr(obj.oidSQLLevel, ""))
    }

    function getSnmpCommunity(obj) {
        return valueOr(obj.snmpCommunity, valueOr(obj.community, "public"))
    }

    function getSnmpPort(obj) {
        return valueOr(obj.snmpPort, valueOr(obj.port, "161"))
    }

    function getPollInterval(obj) {
        return valueOr(obj.pollInterval, valueOr(obj.intervalMs, 2000))
    }

    function appendOidCommand(JsonObject) {
        var RoleID = parseInt(JsonObject.id)
        var oidFrequency  = getOidFrequency(JsonObject)
        var oidRssi       = getOidRssi(JsonObject)
        var oidStatus     = getOidStatus(JsonObject)
        var oidSqlLevel   = getOidSqlLevel(JsonObject)
        var snmpCommunity = getSnmpCommunity(JsonObject)
        var snmpPort      = getSnmpPort(JsonObject)
        var pollInterval  = getPollInterval(JsonObject)

        console.log("appendOidCommand::", JSON.stringify(JsonObject))

        if (checkOidCommand(RoleID)) {
            listOidCommand.append({
                "index": RoleID,
                "name": valueOr(JsonObject.name, ""),
                "freq": oidFrequency,              // alias เดิม
                "rssi": oidRssi,                   // alias เดิม
                "hasRxRadio": valueOr(JsonObject.hasRxRadio, false),
                "ip": valueOr(JsonObject.ip, ""),
                "oidStatus": oidStatus,
                "oidSqlLevel": oidSqlLevel,
                "snmpCommunity": snmpCommunity,
                "snmpPort": snmpPort,
                "pollInterval": pollInterval,
                "visible": valueOr(JsonObject.visible, true),
                "source": "images/Terminal.png"
            })
        } else {
            updateOidCommand(JsonObject)
        }
    }

    function appendRoleData(JsonObject){
        var RoleID = parseInt(JsonObject.index)
        if (checkRoleList(RoleID)){
            console.log("append RoleID",RoleID)
            if (JsonObject.visible === 1)
            {
                console.log("appendRoleData RoleID =", RoleID)
                console.log("appendRoleData name =", JsonObject.name)
                console.log("appendRoleData rs232Id1 =", JsonObject.rs232Id1)
                console.log("appendRoleData rs232Id2 =", JsonObject.rs232Id2)

                for (var i = 1; i <= 16; i++) {
                    console.log("appendRoleData chId" + i + " =", JsonObject["chId" + i])
                }

                console.log("appendRoleData full JsonObject =", JSON.stringify(JsonObject))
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
                console.error("error->",message)
            }
        }
        if (JsonObject.menuID === "listTransmitter")
        {
            console.log("appendTransmitterData listTransmitter",message)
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
            // ถ้ามีผล scan เข้ามา แปลว่า Wi‑Fi manager ทำงานอยู่แล้ว
            // ช่วยกันกรณี toggle ใน QML ยังเป็นค่าเก่าจาก state default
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
        // else if (JsonObject.menuID === "offhotspot")
        // {
        //     curWifiOn = false
        //     curHotspotOn = false
        // }
        // else if (JsonObject.menuID === "onhotspot")
        // {
        //     curWifiOn = false
        //     curHotspotOn = true
        // }
        // else if (JsonObject.menuID === "offWiFi")
        // {
        //     curWifiOn = false
        //     console.log("offWiFi:::",curWifiOn)
        // }
        // else if (JsonObject.menuID === "onWiFi")
        // {
        //     curWifiOn = true
        //     console.log("onWiFi:::",curWifiOn)
        // }
        else if (JsonObject.menuID === "offWiFi")
        {
            setWifiState(false)
            console.log("offWiFi:::", curWifiOn)
        }
        else if (JsonObject.menuID === "onWiFi")
        {
            setWifiState(true)
            console.log("onWiFi:::", curWifiOn)
        }
        else if (JsonObject.menuID === "offhotspot")
        {
            setHotspotState(false)
            console.log("offHotspot:::", curHotspotOn)
        }
        else if (JsonObject.menuID === "onhotspot")
        {
            setHotspotState(true)
            console.log("onHotspot:::", curHotspotOn)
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
            console.log("getWarnParm::", message)

            var TransmitterID = parseInt(JsonObject.txIndex)
            var listIndex = checkCurrentTransmitterList(TransmitterID)

            if (listIndex < 0) {
                console.warn("updateThresholds: not found txIndex =", TransmitterID)
                return
            }

            var th = JsonObject.thresholds || JsonObject

            function hasKey(obj, key) {
                return obj && Object.prototype.hasOwnProperty.call(obj, key)
            }

            function toBool(v) {
                if (typeof v === "boolean") return v
                if (typeof v === "number")  return v !== 0
                if (typeof v === "string") {
                    var s = v.toLowerCase().trim()
                    return s === "1" || s === "true" || s === "yes" || s === "on"
                }
                return false
            }

            function sameValue(a, b) {
                // กันเคส NaN
                if (typeof a === "number" && typeof b === "number") {
                    if (isNaN(a) && isNaN(b)) return true
                }
                return a === b
            }

            var before = listTransmitter.get(listIndex)
            var patch = {}

            if (hasKey(th, "receive_enable"))
                patch.receive_enable = Number(th.receive_enable)

            if (hasKey(th, "receive_ipaddress"))
                patch.receive_ipaddress = String(th.receive_ipaddress)

            if (hasKey(th, "oid"))
                patch.oid = Number(th.oid)

            if (hasKey(th, "devicePowerW"))
                patch.maxWPower = Number(th.devicePowerW)
            else if (hasKey(th, "devicePower"))
                patch.maxWPower = Number(th.devicePower)

            if (hasKey(th, "lowPowerWarningW"))
                patch.warningWPower = Number(th.lowPowerWarningW)
            else if (hasKey(th, "lowPowerWarning"))
                patch.warningWPower = Number(th.lowPowerWarning)

            if (hasKey(th, "lowPowerAlertW"))
                patch.alertWPower = Number(th.lowPowerAlertW)
            else if (hasKey(th, "lowPowerAlert"))
                patch.alertWPower = Number(th.lowPowerAlert)

            if (hasKey(th, "vswrWarning"))
                patch.warningVSWR = Number(th.vswrWarning)

            if (hasKey(th, "vswrAlert"))
                patch.alertVSWR = Number(th.vswrAlert)

            if (hasKey(th, "name"))
                patch.name = String(th.name)

            if (hasKey(th, "freq"))
                patch.freq = Number(th.freq)

            // title คำนวณจากค่าที่ "จะเป็นหลัง update"
            var mergedName = hasKey(patch, "name") ? patch.name : String(before.name ?? "")
            var mergedFreq = hasKey(patch, "freq") ? patch.freq : Number(before.freq ?? 0)
            var mergedTitle = mergedFreq > 0
                            ? mergedName + " " + (mergedFreq / 1e6).toFixed(4) + " MHz"
                            : mergedName

            patch.title = mergedTitle

            // ===== กรองเฉพาะค่าที่เปลี่ยนจริง =====
            var changedPatch = {}
            for (var key in patch) {
                if (!sameValue(before[key], patch[key])) {
                    changedPatch[key] = patch[key]
                }
            }

            // ไม่มีอะไรเปลี่ยน -> ไม่ต้อง set
            if (Object.keys(changedPatch).length === 0) {
                console.log("getWarnParm: no changes, skip update")
                return
            }

            console.log("========== BEFORE SET ==========")
            console.log("listIndex =", listIndex, "txIndex =", TransmitterID)
            console.log("before =", JSON.stringify(before))
            console.log("patch =", JSON.stringify(patch))
            console.log("changedPatch =", JSON.stringify(changedPatch))

            for (var k in changedPatch) {
                console.log(
                    "[CHANGED] " + k +
                    " | old =", before[k],
                    " | new =", changedPatch[k]
                )
            }

            listTransmitter.set(listIndex, changedPatch)

            var after = listTransmitter.get(listIndex)
            console.log("========== AFTER SET ==========")
            console.log("after =", JSON.stringify(after))

            transmitterModelUpdated(TransmitterID)

            console.log("updateThresholds ok @", listIndex, JSON.stringify(changedPatch))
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
        else if (JsonObject.menuID === "system") {
            console.log("qml manage getSystemPage:", message)

            currentNTPServer = JsonObject.ntpServer || ""

            if (JsonObject.location !== undefined &&
                JsonObject.location !== null &&
                JsonObject.location !== "" &&
                JsonObject.location !== "Select location") {

                currentTimeZone = JsonObject.location
                setLocation(currentTimeZone)
            }

            updateNTPServer(currentNTPServer)
        }
        else if (JsonObject.menuID === "setLocation") {
            console.log("qml manage setLocation:", message)

            currentTimeZone = JsonObject.location
            setLocation(currentTimeZone)
        }
        else if (JsonObject.menuID === "updateNTPServer") {
            console.log("qml manage updateNTPServer:", message)

            currentNTPServer = JsonObject.ntpServer
            updateNTPServer(currentNTPServer)
        }
        else
        {
            console.log("qml else << ",message)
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
            font.family: k2d.name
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
                font.family: k2d.name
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
            font.family: k2d.name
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
                    font.family: k2d.name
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
                        font.family: k2d.name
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
                        font.family: k2d.name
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
    }

    ListModel {
        id: listOidCommand
        ListElement {
            index: 0
            source: "images/addTerminal.png"
            name: "New SNMP"
            nameShow: "Disable"
            freq: ""
            rssi: ""
            hasRxRadio: false
            ip: ""
            oidStatus: ""
            oidSqlLevel: ""
            snmpCommunity: "public"
            snmpPort: "161"
            pollInterval: 2000
            visible: true
        }
    }

    ListModel
    {
        id: listTransmitter
        ListElement {index:0; warning:false; alert:false; source: "images/newRadio.png"; name:"New Power Sensor"; nameShow:"Disable"; ipaddress:"000.000.000.000";maxWPower:50;warningWPower:50;warningVSWR:1.00;warningRssi:-90;alertWPower:50;alertVSWR:1.00;alertRssi:-90;interval:1;freq:109000000;receive_enable:0;receive_ipaddress:"000.000.000.000";oid:0;}
    }

    ListModel
    {
        id: listRole
        ListElement {index:0; source: "images/newRoleIcon.png"; name:"New Site";txId1:0;txId2:0;txId3:0;txId4:0;txId5:0;txId6:0;txId7:0;txId8:0;txId9:0;txId10:0;txId11:0;txId12:0;txId13:0;txId14:0;txId15:0;txId16:0;rs232Id1:false;rs232Id2:false}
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
                if (!isPageEnabledByFeature(currentIndex)) {
                    console.warn("Page blocked by hardware feature flag. index=", currentIndex)
                    currentIndex = 0
                    return
                }

                if (currentIndex === 14 || currentIndex === 9) {
                    stackView.push(listmodel.get(currentIndex).source, { appWindow: window })
                }else {
                    stackView.push(listmodel.get(currentIndex).source)
                }

                stackView.currentItem.objectName = listmodel.get(currentIndex).name
                backButtonImage.source = "images/back.png"
                drawer_bottomBar.dragMargin = 0
            }
            else if (currentIndex == 0)
            {
                stackView.pop(null)
                stackView.currentItem.objectName = "Home"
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
                // contentDialog.open()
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
                font.family: k2d.name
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
























































