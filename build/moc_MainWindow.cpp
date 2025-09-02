/****************************************************************************
** Meta object code from reading C++ file 'MainWindow.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.15.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <memory>
#include "../MainWindow.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#include <QtCore/QList>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'MainWindow.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.15.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_MainWindow_t {
    QByteArrayData data[142];
    char stringdata0[1947];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_MainWindow_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_MainWindow_t qt_meta_stringdata_MainWindow = {
    {
QT_MOC_LITERAL(0, 0, 10), // "MainWindow"
QT_MOC_LITERAL(1, 11, 7), // "snmpget"
QT_MOC_LITERAL(2, 19, 0), // ""
QT_MOC_LITERAL(3, 20, 9), // "ipAddress"
QT_MOC_LITERAL(4, 30, 9), // "community"
QT_MOC_LITERAL(5, 40, 6), // "oidStr"
QT_MOC_LITERAL(6, 47, 9), // "timeoutMs"
QT_MOC_LITERAL(7, 57, 23), // "socketClientsendMessage"
QT_MOC_LITERAL(8, 81, 10), // "cppCommand"
QT_MOC_LITERAL(9, 92, 7), // "jsonMsg"
QT_MOC_LITERAL(10, 100, 12), // "sentToserial"
QT_MOC_LITERAL(11, 113, 7), // "qmlJson"
QT_MOC_LITERAL(12, 121, 7), // "ttyTHSx"
QT_MOC_LITERAL(13, 129, 16), // "insertOidCommand"
QT_MOC_LITERAL(14, 146, 2), // "id"
QT_MOC_LITERAL(15, 149, 4), // "name"
QT_MOC_LITERAL(16, 154, 4), // "freq"
QT_MOC_LITERAL(17, 159, 4), // "rssi"
QT_MOC_LITERAL(18, 164, 16), // "updateOidCommand"
QT_MOC_LITERAL(19, 181, 20), // "deleteOidCommandById"
QT_MOC_LITERAL(20, 202, 16), // "updateRoleSignal"
QT_MOC_LITERAL(21, 219, 8), // "rolename"
QT_MOC_LITERAL(22, 228, 10), // "QList<int>"
QT_MOC_LITERAL(23, 239, 5), // "txIDs"
QT_MOC_LITERAL(24, 245, 8), // "rs232Id1"
QT_MOC_LITERAL(25, 254, 8), // "rs232Id2"
QT_MOC_LITERAL(26, 263, 16), // "insertRoleSignal"
QT_MOC_LITERAL(27, 280, 16), // "deleteRoleSignal"
QT_MOC_LITERAL(28, 297, 23), // "insertTransmitterSignal"
QT_MOC_LITERAL(29, 321, 7), // "txIndex"
QT_MOC_LITERAL(30, 329, 15), // "maxFwdPowerWatt"
QT_MOC_LITERAL(31, 345, 17), // "alertFwdPowerWatt"
QT_MOC_LITERAL(32, 363, 19), // "warningFwdPowerWatt"
QT_MOC_LITERAL(33, 383, 9), // "alertRssi"
QT_MOC_LITERAL(34, 393, 11), // "warningRssi"
QT_MOC_LITERAL(35, 405, 8), // "interval"
QT_MOC_LITERAL(36, 414, 9), // "alertVSWR"
QT_MOC_LITERAL(37, 424, 11), // "warningVSWR"
QT_MOC_LITERAL(38, 436, 11), // "stationName"
QT_MOC_LITERAL(39, 448, 9), // "frequency"
QT_MOC_LITERAL(40, 458, 14), // "receive_enable"
QT_MOC_LITERAL(41, 473, 17), // "receive_ipaddress"
QT_MOC_LITERAL(42, 491, 3), // "oid"
QT_MOC_LITERAL(43, 495, 23), // "updateTransmitterSignal"
QT_MOC_LITERAL(44, 519, 23), // "deleteTransmitterSignal"
QT_MOC_LITERAL(45, 543, 26), // "insertSystemSettingsSignal"
QT_MOC_LITERAL(46, 570, 3), // "ntp"
QT_MOC_LITERAL(47, 574, 9), // "ntpServer"
QT_MOC_LITERAL(48, 584, 12), // "timeLocation"
QT_MOC_LITERAL(49, 597, 26), // "updateSystemSettingsSignal"
QT_MOC_LITERAL(50, 624, 26), // "deleteSystemSettingsSignal"
QT_MOC_LITERAL(51, 651, 23), // "insertSerialRadioSignal"
QT_MOC_LITERAL(52, 675, 7), // "ttyTHS1"
QT_MOC_LITERAL(53, 683, 7), // "ttyTHS2"
QT_MOC_LITERAL(54, 691, 23), // "updateSerialRadioSignal"
QT_MOC_LITERAL(55, 715, 23), // "deleteSerialRadioSignal"
QT_MOC_LITERAL(56, 739, 19), // "insertNetworkSignal"
QT_MOC_LITERAL(57, 759, 13), // "interfaceName"
QT_MOC_LITERAL(58, 773, 10), // "dhcpmethod"
QT_MOC_LITERAL(59, 784, 9), // "ipaddress"
QT_MOC_LITERAL(60, 794, 6), // "subnet"
QT_MOC_LITERAL(61, 801, 7), // "gateway"
QT_MOC_LITERAL(62, 809, 6), // "pridns"
QT_MOC_LITERAL(63, 816, 6), // "secdns"
QT_MOC_LITERAL(64, 823, 19), // "updateNetworkSignal"
QT_MOC_LITERAL(65, 843, 19), // "deleteNetworkSignal"
QT_MOC_LITERAL(66, 863, 25), // "insertRoleSelectionSignal"
QT_MOC_LITERAL(67, 889, 6), // "roleId"
QT_MOC_LITERAL(68, 896, 25), // "updateRoleSelectionSignal"
QT_MOC_LITERAL(69, 922, 25), // "deleteRoleSelectionSignal"
QT_MOC_LITERAL(70, 948, 28), // "insertNetworkSelectionSignal"
QT_MOC_LITERAL(71, 977, 6), // "select"
QT_MOC_LITERAL(72, 984, 28), // "updateNetworkSelectionSignal"
QT_MOC_LITERAL(73, 1013, 28), // "deleteNetworkSelectionSignal"
QT_MOC_LITERAL(74, 1042, 9), // "connected"
QT_MOC_LITERAL(75, 1052, 15), // "wifiAddressSlot"
QT_MOC_LITERAL(76, 1068, 10), // "phyNetwork"
QT_MOC_LITERAL(77, 1079, 18), // "cppSubmitTextFiled"
QT_MOC_LITERAL(78, 1098, 10), // "qmlCommand"
QT_MOC_LITERAL(79, 1109, 12), // "timerProcess"
QT_MOC_LITERAL(80, 1122, 9), // "sendtoqml"
QT_MOC_LITERAL(81, 1132, 8), // "jsonData"
QT_MOC_LITERAL(82, 1141, 16), // "indexScreenBlank"
QT_MOC_LITERAL(83, 1158, 13), // "appendOidList"
QT_MOC_LITERAL(84, 1172, 17), // "QList<OidCommand>"
QT_MOC_LITERAL(85, 1190, 14), // "updateDataSlot"
QT_MOC_LITERAL(86, 1205, 10), // "OidCommand"
QT_MOC_LITERAL(87, 1216, 16), // "deleteOidCommand"
QT_MOC_LITERAL(88, 1233, 15), // "connectedServer"
QT_MOC_LITERAL(89, 1249, 11), // "QWebSocket*"
QT_MOC_LITERAL(90, 1261, 9), // "newClient"
QT_MOC_LITERAL(91, 1271, 14), // "pwdMonitorSlot"
QT_MOC_LITERAL(92, 1286, 16), // "logoutTimeSignal"
QT_MOC_LITERAL(93, 1303, 11), // "initNetwork"
QT_MOC_LITERAL(94, 1315, 11), // "receiveLoop"
QT_MOC_LITERAL(95, 1327, 15), // "turnOffWifiSlot"
QT_MOC_LITERAL(96, 1343, 8), // "roleSlot"
QT_MOC_LITERAL(97, 1352, 15), // "transmitterSlot"
QT_MOC_LITERAL(98, 1368, 18), // "systemSettingsSlot"
QT_MOC_LITERAL(99, 1387, 15), // "serialRadioSlot"
QT_MOC_LITERAL(100, 1403, 11), // "networkSlot"
QT_MOC_LITERAL(101, 1415, 17), // "roleSelectionSlot"
QT_MOC_LITERAL(102, 1433, 20), // "networkSelectionSlot"
QT_MOC_LITERAL(103, 1454, 16), // "onSnmpEntryFound"
QT_MOC_LITERAL(104, 1471, 5), // "value"
QT_MOC_LITERAL(105, 1477, 14), // "onSnmpFinished"
QT_MOC_LITERAL(106, 1492, 11), // "onSnmpError"
QT_MOC_LITERAL(107, 1504, 5), // "error"
QT_MOC_LITERAL(108, 1510, 18), // "setTimeHWClockSlot"
QT_MOC_LITERAL(109, 1529, 17), // "getIndexTimerSlot"
QT_MOC_LITERAL(110, 1547, 13), // "updateNetwork"
QT_MOC_LITERAL(111, 1561, 4), // "DHCP"
QT_MOC_LITERAL(112, 1566, 12), // "LocalAddress"
QT_MOC_LITERAL(113, 1579, 7), // "Netmask"
QT_MOC_LITERAL(114, 1587, 7), // "Gateway"
QT_MOC_LITERAL(115, 1595, 4), // "DNS1"
QT_MOC_LITERAL(116, 1600, 4), // "DNS2"
QT_MOC_LITERAL(117, 1605, 14), // "phyNetworkName"
QT_MOC_LITERAL(118, 1620, 17), // "updateNetworkInfo"
QT_MOC_LITERAL(119, 1638, 10), // "macAddress"
QT_MOC_LITERAL(120, 1649, 16), // "updateNewAddress"
QT_MOC_LITERAL(121, 1666, 14), // "restartnetwork"
QT_MOC_LITERAL(122, 1681, 11), // "setLocation"
QT_MOC_LITERAL(123, 1693, 8), // "location"
QT_MOC_LITERAL(124, 1702, 11), // "getTimezone"
QT_MOC_LITERAL(125, 1714, 15), // "updateNTPServer"
QT_MOC_LITERAL(126, 1730, 18), // "setcurrentDatetime"
QT_MOC_LITERAL(127, 1749, 24), // "broadcastCurrentDateTime"
QT_MOC_LITERAL(128, 1774, 14), // "getMonitorPage"
QT_MOC_LITERAL(129, 1789, 9), // "webSender"
QT_MOC_LITERAL(130, 1799, 14), // "getNetworkPage"
QT_MOC_LITERAL(131, 1814, 10), // "getThruLan"
QT_MOC_LITERAL(132, 1825, 7), // "getRole"
QT_MOC_LITERAL(133, 1833, 13), // "getSystemPage"
QT_MOC_LITERAL(134, 1847, 18), // "socketClientClosed"
QT_MOC_LITERAL(135, 1866, 19), // "TextMessageReceived"
QT_MOC_LITERAL(136, 1886, 7), // "message"
QT_MOC_LITERAL(137, 1894, 16), // "turnoffBackLight"
QT_MOC_LITERAL(138, 1911, 3), // "val"
QT_MOC_LITERAL(139, 1915, 14), // "updateFirmware"
QT_MOC_LITERAL(140, 1930, 8), // "ApplyCal"
QT_MOC_LITERAL(141, 1939, 7) // "radioID"

    },
    "MainWindow\0snmpget\0\0ipAddress\0community\0"
    "oidStr\0timeoutMs\0socketClientsendMessage\0"
    "cppCommand\0jsonMsg\0sentToserial\0qmlJson\0"
    "ttyTHSx\0insertOidCommand\0id\0name\0freq\0"
    "rssi\0updateOidCommand\0deleteOidCommandById\0"
    "updateRoleSignal\0rolename\0QList<int>\0"
    "txIDs\0rs232Id1\0rs232Id2\0insertRoleSignal\0"
    "deleteRoleSignal\0insertTransmitterSignal\0"
    "txIndex\0maxFwdPowerWatt\0alertFwdPowerWatt\0"
    "warningFwdPowerWatt\0alertRssi\0warningRssi\0"
    "interval\0alertVSWR\0warningVSWR\0"
    "stationName\0frequency\0receive_enable\0"
    "receive_ipaddress\0oid\0updateTransmitterSignal\0"
    "deleteTransmitterSignal\0"
    "insertSystemSettingsSignal\0ntp\0ntpServer\0"
    "timeLocation\0updateSystemSettingsSignal\0"
    "deleteSystemSettingsSignal\0"
    "insertSerialRadioSignal\0ttyTHS1\0ttyTHS2\0"
    "updateSerialRadioSignal\0deleteSerialRadioSignal\0"
    "insertNetworkSignal\0interfaceName\0"
    "dhcpmethod\0ipaddress\0subnet\0gateway\0"
    "pridns\0secdns\0updateNetworkSignal\0"
    "deleteNetworkSignal\0insertRoleSelectionSignal\0"
    "roleId\0updateRoleSelectionSignal\0"
    "deleteRoleSelectionSignal\0"
    "insertNetworkSelectionSignal\0select\0"
    "updateNetworkSelectionSignal\0"
    "deleteNetworkSelectionSignal\0connected\0"
    "wifiAddressSlot\0phyNetwork\0"
    "cppSubmitTextFiled\0qmlCommand\0"
    "timerProcess\0sendtoqml\0jsonData\0"
    "indexScreenBlank\0appendOidList\0"
    "QList<OidCommand>\0updateDataSlot\0"
    "OidCommand\0deleteOidCommand\0connectedServer\0"
    "QWebSocket*\0newClient\0pwdMonitorSlot\0"
    "logoutTimeSignal\0initNetwork\0receiveLoop\0"
    "turnOffWifiSlot\0roleSlot\0transmitterSlot\0"
    "systemSettingsSlot\0serialRadioSlot\0"
    "networkSlot\0roleSelectionSlot\0"
    "networkSelectionSlot\0onSnmpEntryFound\0"
    "value\0onSnmpFinished\0onSnmpError\0error\0"
    "setTimeHWClockSlot\0getIndexTimerSlot\0"
    "updateNetwork\0DHCP\0LocalAddress\0Netmask\0"
    "Gateway\0DNS1\0DNS2\0phyNetworkName\0"
    "updateNetworkInfo\0macAddress\0"
    "updateNewAddress\0restartnetwork\0"
    "setLocation\0location\0getTimezone\0"
    "updateNTPServer\0setcurrentDatetime\0"
    "broadcastCurrentDateTime\0getMonitorPage\0"
    "webSender\0getNetworkPage\0getThruLan\0"
    "getRole\0getSystemPage\0socketClientClosed\0"
    "TextMessageReceived\0message\0"
    "turnoffBackLight\0val\0updateFirmware\0"
    "ApplyCal\0radioID"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_MainWindow[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
      74,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      28,       // signalCount

 // signals: name, argc, parameters, tag, flags
       1,    4,  384,    2, 0x06 /* Public */,
       7,    1,  393,    2, 0x06 /* Public */,
       8,    1,  396,    2, 0x06 /* Public */,
      10,    2,  399,    2, 0x06 /* Public */,
      13,    4,  404,    2, 0x06 /* Public */,
      18,    4,  413,    2, 0x06 /* Public */,
      19,    1,  422,    2, 0x06 /* Public */,
      20,    5,  425,    2, 0x06 /* Public */,
      26,    5,  436,    2, 0x06 /* Public */,
      27,    1,  447,    2, 0x06 /* Public */,
      28,   15,  450,    2, 0x06 /* Public */,
      43,   15,  481,    2, 0x06 /* Public */,
      44,    1,  512,    2, 0x06 /* Public */,
      45,    3,  515,    2, 0x06 /* Public */,
      49,    4,  522,    2, 0x06 /* Public */,
      50,    1,  531,    2, 0x06 /* Public */,
      51,    2,  534,    2, 0x06 /* Public */,
      54,    3,  539,    2, 0x06 /* Public */,
      55,    1,  546,    2, 0x06 /* Public */,
      56,    7,  549,    2, 0x06 /* Public */,
      64,    8,  564,    2, 0x06 /* Public */,
      65,    1,  581,    2, 0x06 /* Public */,
      66,    1,  584,    2, 0x06 /* Public */,
      68,    1,  587,    2, 0x06 /* Public */,
      69,    0,  590,    2, 0x06 /* Public */,
      70,    2,  591,    2, 0x06 /* Public */,
      72,    2,  596,    2, 0x06 /* Public */,
      73,    0,  601,    2, 0x06 /* Public */,

 // slots: name, argc, parameters, tag, flags
      74,    1,  602,    2, 0x0a /* Public */,
      75,    1,  605,    2, 0x0a /* Public */,
      77,    1,  608,    2, 0x0a /* Public */,
      79,    0,  611,    2, 0x0a /* Public */,
      80,    1,  612,    2, 0x0a /* Public */,
      82,    1,  615,    2, 0x0a /* Public */,
      83,    1,  618,    2, 0x0a /* Public */,
      85,    2,  621,    2, 0x0a /* Public */,
      87,    2,  626,    2, 0x0a /* Public */,
      88,    1,  631,    2, 0x0a /* Public */,
      91,    1,  634,    2, 0x0a /* Public */,
      92,    1,  637,    2, 0x0a /* Public */,
      93,    0,  640,    2, 0x08 /* Private */,
      94,    0,  641,    2, 0x08 /* Private */,
      95,    0,  642,    2, 0x08 /* Private */,
      96,    5,  643,    2, 0x08 /* Private */,
      97,   15,  654,    2, 0x08 /* Private */,
      98,    3,  685,    2, 0x08 /* Private */,
      99,    2,  692,    2, 0x08 /* Private */,
     100,    7,  697,    2, 0x08 /* Private */,
     101,    1,  712,    2, 0x08 /* Private */,
     102,    2,  715,    2, 0x08 /* Private */,
     103,    2,  720,    2, 0x08 /* Private */,
     105,    0,  725,    2, 0x08 /* Private */,
     106,    1,  726,    2, 0x08 /* Private */,
     108,    0,  729,    2, 0x08 /* Private */,
     109,    0,  730,    2, 0x08 /* Private */,
     110,    7,  731,    2, 0x08 /* Private */,
     118,    9,  746,    2, 0x08 /* Private */,
     120,    0,  765,    2, 0x08 /* Private */,
     121,    0,  766,    2, 0x08 /* Private */,
     122,    1,  767,    2, 0x08 /* Private */,
     124,    0,  770,    2, 0x08 /* Private */,
     125,    1,  771,    2, 0x08 /* Private */,
     126,    1,  774,    2, 0x08 /* Private */,
     127,    0,  777,    2, 0x08 /* Private */,
     128,    1,  778,    2, 0x08 /* Private */,
     130,    1,  781,    2, 0x08 /* Private */,
     131,    1,  784,    2, 0x08 /* Private */,
     132,    1,  787,    2, 0x08 /* Private */,
     133,    1,  790,    2, 0x08 /* Private */,
     134,    2,  793,    2, 0x08 /* Private */,
     135,    3,  798,    2, 0x08 /* Private */,
     137,    1,  805,    2, 0x08 /* Private */,
     139,    0,  808,    2, 0x08 /* Private */,
     140,    2,  809,    2, 0x08 /* Private */,

 // signals: parameters
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::Int,    3,    4,    5,    6,
    QMetaType::Void, QMetaType::QString,    2,
    QMetaType::Void, QMetaType::QVariant,    9,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   11,   12,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString,   14,   15,   16,   17,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString,   14,   15,   16,   17,
    QMetaType::Void, QMetaType::Int,   14,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 22, QMetaType::Int, QMetaType::Int,   14,   21,   23,   24,   25,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 22, QMetaType::Int, QMetaType::Int,   14,   21,   23,   24,   25,
    QMetaType::Void, QMetaType::Int,   14,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   29,   30,   31,   32,   33,   34,   35,   36,   37,   38,   39,    3,   40,   41,   42,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   29,   30,   31,   32,   33,   34,   35,   36,   37,   38,   39,    3,   40,   41,   42,
    QMetaType::Void, QMetaType::Int,   29,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString,   46,   47,   48,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::QString, QMetaType::QString,   14,   46,   47,   48,
    QMetaType::Void, QMetaType::Int,   14,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   52,   53,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int,   14,   52,   53,
    QMetaType::Void, QMetaType::Int,   14,
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   57,   58,   59,   60,   61,   62,   63,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   14,   57,   58,   59,   60,   61,   62,   63,
    QMetaType::Void, QMetaType::Int,   14,
    QMetaType::Void, QMetaType::Int,   67,
    QMetaType::Void, QMetaType::Int,   67,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,   71,   15,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,   71,   15,
    QMetaType::Void,

 // slots: parameters
    QMetaType::Void, QMetaType::QString,    2,
    QMetaType::Void, 0x80000000 | 76,    2,
    QMetaType::Void, QMetaType::QString,   78,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   81,
    QMetaType::Void, QMetaType::Int,    2,
    QMetaType::Void, 0x80000000 | 84,    2,
    QMetaType::Void, 0x80000000 | 86, QMetaType::Int,    2,    2,
    QMetaType::Void, 0x80000000 | 86, QMetaType::Int,    2,    2,
    QMetaType::Void, 0x80000000 | 89,   90,
    QMetaType::Void, QMetaType::QString,    2,
    QMetaType::Void, QMetaType::Int,    2,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 22, QMetaType::Int, QMetaType::Int,   14,   21,   23,   24,   25,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   29,   30,   31,   32,   33,   34,   35,   36,   37,   38,   39,    3,   40,   41,   42,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString,   46,   47,   48,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   52,   53,
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   57,   58,   59,   60,   61,   62,   63,
    QMetaType::Void, QMetaType::Int,    2,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,    2,    2,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   42,  104,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,  107,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::UChar, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,  111,  112,  113,  114,  115,  116,  117,
    QMetaType::Void, QMetaType::SChar, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   58,   59,   60,   61,   62,   63,   47,  119,  117,
    QMetaType::Void,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,  123,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,  104,
    QMetaType::Void, QMetaType::QString,  104,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 89,  129,
    QMetaType::Void, 0x80000000 | 89,  129,
    QMetaType::Void, 0x80000000 | 89,  129,
    QMetaType::Void, 0x80000000 | 89,  129,
    QMetaType::Void, 0x80000000 | 89,  129,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,   29,   59,
    QMetaType::Void, QMetaType::QString, QMetaType::Int, QMetaType::QString,  136,   29,   59,
    QMetaType::Void, QMetaType::Bool,  138,
    QMetaType::Void,
    QMetaType::Void, QMetaType::UChar, QMetaType::QString,  141,  136,

       0        // eod
};

void MainWindow::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<MainWindow *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->snmpget((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4]))); break;
        case 1: _t->socketClientsendMessage((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 2: _t->cppCommand((*reinterpret_cast< QVariant(*)>(_a[1]))); break;
        case 3: _t->sentToserial((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 4: _t->insertOidCommand((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4]))); break;
        case 5: _t->updateOidCommand((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4]))); break;
        case 6: _t->deleteOidCommandById((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 7: _t->updateRoleSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 8: _t->insertRoleSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 9: _t->deleteRoleSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 10: _t->insertTransmitterSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 11: _t->updateTransmitterSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 12: _t->deleteTransmitterSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 13: _t->insertSystemSettingsSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3]))); break;
        case 14: _t->updateSystemSettingsSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4]))); break;
        case 15: _t->deleteSystemSettingsSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 16: _t->insertSerialRadioSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 17: _t->updateSerialRadioSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3]))); break;
        case 18: _t->deleteSerialRadioSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 19: _t->insertNetworkSignal((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7]))); break;
        case 20: _t->updateNetworkSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7])),(*reinterpret_cast< const QString(*)>(_a[8]))); break;
        case 21: _t->deleteNetworkSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 22: _t->insertRoleSelectionSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 23: _t->updateRoleSelectionSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 24: _t->deleteRoleSelectionSignal(); break;
        case 25: _t->insertNetworkSelectionSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 26: _t->updateNetworkSelectionSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 27: _t->deleteNetworkSelectionSignal(); break;
        case 28: _t->connected((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 29: _t->wifiAddressSlot((*reinterpret_cast< phyNetwork(*)>(_a[1]))); break;
        case 30: _t->cppSubmitTextFiled((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 31: _t->timerProcess(); break;
        case 32: _t->sendtoqml((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 33: _t->indexScreenBlank((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 34: _t->appendOidList((*reinterpret_cast< QList<OidCommand>(*)>(_a[1]))); break;
        case 35: _t->updateDataSlot((*reinterpret_cast< OidCommand(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 36: _t->deleteOidCommand((*reinterpret_cast< OidCommand(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 37: _t->connectedServer((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 38: _t->pwdMonitorSlot((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 39: _t->logoutTimeSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 40: _t->initNetwork(); break;
        case 41: _t->receiveLoop(); break;
        case 42: _t->turnOffWifiSlot(); break;
        case 43: _t->roleSlot((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 44: _t->transmitterSlot((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 45: _t->systemSettingsSlot((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3]))); break;
        case 46: _t->serialRadioSlot((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 47: _t->networkSlot((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7]))); break;
        case 48: _t->roleSelectionSlot((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 49: _t->networkSelectionSlot((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 50: _t->onSnmpEntryFound((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2]))); break;
        case 51: _t->onSnmpFinished(); break;
        case 52: _t->onSnmpError((*reinterpret_cast< const QString(*)>(_a[1]))); break;
        case 53: _t->setTimeHWClockSlot(); break;
        case 54: _t->getIndexTimerSlot(); break;
        case 55: _t->updateNetwork((*reinterpret_cast< quint8(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4])),(*reinterpret_cast< QString(*)>(_a[5])),(*reinterpret_cast< QString(*)>(_a[6])),(*reinterpret_cast< QString(*)>(_a[7]))); break;
        case 56: _t->updateNetworkInfo((*reinterpret_cast< qint8(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4])),(*reinterpret_cast< QString(*)>(_a[5])),(*reinterpret_cast< QString(*)>(_a[6])),(*reinterpret_cast< QString(*)>(_a[7])),(*reinterpret_cast< QString(*)>(_a[8])),(*reinterpret_cast< QString(*)>(_a[9]))); break;
        case 57: _t->updateNewAddress(); break;
        case 58: _t->restartnetwork(); break;
        case 59: _t->setLocation((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 60: _t->getTimezone(); break;
        case 61: _t->updateNTPServer((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 62: _t->setcurrentDatetime((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 63: _t->broadcastCurrentDateTime(); break;
        case 64: _t->getMonitorPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 65: _t->getNetworkPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 66: _t->getThruLan((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 67: _t->getRole((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 68: _t->getSystemPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 69: _t->socketClientClosed((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 70: _t->TextMessageReceived((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3]))); break;
        case 71: _t->turnoffBackLight((*reinterpret_cast< bool(*)>(_a[1]))); break;
        case 72: _t->updateFirmware(); break;
        case 73: _t->ApplyCal((*reinterpret_cast< quint8(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        default: ;
        }
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        switch (_id) {
        default: *reinterpret_cast<int*>(_a[0]) = -1; break;
        case 7:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        case 8:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        case 37:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 43:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        case 64:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 65:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 66:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 67:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 68:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (MainWindow::*)(const QString & , const QString & , const QString & , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::snmpget)) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::socketClientsendMessage)) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(QVariant );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::cppCommand)) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(QString , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::sentToserial)) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , QString , QString , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertOidCommand)) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , QString , QString , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateOidCommand)) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteOidCommandById)) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , const QString & , const QList<int> & , int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateRoleSignal)) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , const QString & , const QList<int> & , int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertRoleSignal)) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteRoleSignal)) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , int , int , int , double , double , int , double , double , const QString & , int , const QString & , int , const QString & , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertTransmitterSignal)) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , int , int , int , double , double , int , double , double , const QString & , int , const QString & , int , const QString & , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateTransmitterSignal)) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteTransmitterSignal)) {
                *result = 12;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertSystemSettingsSignal)) {
                *result = 13;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , int , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateSystemSettingsSignal)) {
                *result = 14;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteSystemSettingsSignal)) {
                *result = 15;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertSerialRadioSignal)) {
                *result = 16;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateSerialRadioSignal)) {
                *result = 17;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteSerialRadioSignal)) {
                *result = 18;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(const QString & , const QString & , const QString & , const QString & , const QString & , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertNetworkSignal)) {
                *result = 19;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , const QString & , const QString & , const QString & , const QString & , const QString & , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateNetworkSignal)) {
                *result = 20;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteNetworkSignal)) {
                *result = 21;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertRoleSelectionSignal)) {
                *result = 22;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateRoleSelectionSignal)) {
                *result = 23;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteRoleSelectionSignal)) {
                *result = 24;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::insertNetworkSelectionSignal)) {
                *result = 25;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)(int , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::updateNetworkSelectionSignal)) {
                *result = 26;
                return;
            }
        }
        {
            using _t = void (MainWindow::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&MainWindow::deleteNetworkSelectionSignal)) {
                *result = 27;
                return;
            }
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject MainWindow::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_MainWindow.data,
    qt_meta_data_MainWindow,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *MainWindow::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *MainWindow::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_MainWindow.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int MainWindow::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 74)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 74;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 74)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 74;
    }
    return _id;
}

// SIGNAL 0
void MainWindow::snmpget(const QString & _t1, const QString & _t2, const QString & _t3, int _t4)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))) };
    QMetaObject::activate(this, &staticMetaObject, 0, _a);
}

// SIGNAL 1
void MainWindow::socketClientsendMessage(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 1, _a);
}

// SIGNAL 2
void MainWindow::cppCommand(QVariant _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 2, _a);
}

// SIGNAL 3
void MainWindow::sentToserial(QString _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 3, _a);
}

// SIGNAL 4
void MainWindow::insertOidCommand(int _t1, QString _t2, QString _t3, QString _t4)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))) };
    QMetaObject::activate(this, &staticMetaObject, 4, _a);
}

// SIGNAL 5
void MainWindow::updateOidCommand(int _t1, QString _t2, QString _t3, QString _t4)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))) };
    QMetaObject::activate(this, &staticMetaObject, 5, _a);
}

// SIGNAL 6
void MainWindow::deleteOidCommandById(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void MainWindow::updateRoleSignal(int _t1, const QString & _t2, const QList<int> & _t3, int _t4, int _t5)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void MainWindow::insertRoleSignal(int _t1, const QString & _t2, const QList<int> & _t3, int _t4, int _t5)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}

// SIGNAL 9
void MainWindow::deleteRoleSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 9, _a);
}

// SIGNAL 10
void MainWindow::insertTransmitterSignal(int _t1, int _t2, int _t3, int _t4, double _t5, double _t6, int _t7, double _t8, double _t9, const QString & _t10, int _t11, const QString & _t12, int _t13, const QString & _t14, int _t15)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t8))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t9))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t10))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t11))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t12))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t13))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t14))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t15))) };
    QMetaObject::activate(this, &staticMetaObject, 10, _a);
}

// SIGNAL 11
void MainWindow::updateTransmitterSignal(int _t1, int _t2, int _t3, int _t4, double _t5, double _t6, int _t7, double _t8, double _t9, const QString & _t10, int _t11, const QString & _t12, int _t13, const QString & _t14, int _t15)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t8))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t9))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t10))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t11))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t12))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t13))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t14))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t15))) };
    QMetaObject::activate(this, &staticMetaObject, 11, _a);
}

// SIGNAL 12
void MainWindow::deleteTransmitterSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 12, _a);
}

// SIGNAL 13
void MainWindow::insertSystemSettingsSignal(int _t1, const QString & _t2, const QString & _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))) };
    QMetaObject::activate(this, &staticMetaObject, 13, _a);
}

// SIGNAL 14
void MainWindow::updateSystemSettingsSignal(int _t1, int _t2, const QString & _t3, const QString & _t4)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))) };
    QMetaObject::activate(this, &staticMetaObject, 14, _a);
}

// SIGNAL 15
void MainWindow::deleteSystemSettingsSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 15, _a);
}

// SIGNAL 16
void MainWindow::insertSerialRadioSignal(int _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 16, _a);
}

// SIGNAL 17
void MainWindow::updateSerialRadioSignal(int _t1, int _t2, int _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))) };
    QMetaObject::activate(this, &staticMetaObject, 17, _a);
}

// SIGNAL 18
void MainWindow::deleteSerialRadioSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 18, _a);
}

// SIGNAL 19
void MainWindow::insertNetworkSignal(const QString & _t1, const QString & _t2, const QString & _t3, const QString & _t4, const QString & _t5, const QString & _t6, const QString & _t7)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))) };
    QMetaObject::activate(this, &staticMetaObject, 19, _a);
}

// SIGNAL 20
void MainWindow::updateNetworkSignal(int _t1, const QString & _t2, const QString & _t3, const QString & _t4, const QString & _t5, const QString & _t6, const QString & _t7, const QString & _t8)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t8))) };
    QMetaObject::activate(this, &staticMetaObject, 20, _a);
}

// SIGNAL 21
void MainWindow::deleteNetworkSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 21, _a);
}

// SIGNAL 22
void MainWindow::insertRoleSelectionSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 22, _a);
}

// SIGNAL 23
void MainWindow::updateRoleSelectionSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 23, _a);
}

// SIGNAL 24
void MainWindow::deleteRoleSelectionSignal()
{
    QMetaObject::activate(this, &staticMetaObject, 24, nullptr);
}

// SIGNAL 25
void MainWindow::insertNetworkSelectionSignal(int _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 25, _a);
}

// SIGNAL 26
void MainWindow::updateNetworkSelectionSignal(int _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 26, _a);
}

// SIGNAL 27
void MainWindow::deleteNetworkSelectionSignal()
{
    QMetaObject::activate(this, &staticMetaObject, 27, nullptr);
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
