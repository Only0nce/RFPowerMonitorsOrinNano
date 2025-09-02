/****************************************************************************
** Meta object code from reading C++ file 'Database.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.15.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <memory>
#include "../Database.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#include <QtCore/QList>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'Database.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.15.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_Database_t {
    QByteArrayData data[88];
    char stringdata0[1195];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_Database_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_Database_t qt_meta_stringdata_Database = {
    {
QT_MOC_LITERAL(0, 0, 8), // "Database"
QT_MOC_LITERAL(1, 9, 10), // "mysqlError"
QT_MOC_LITERAL(2, 20, 0), // ""
QT_MOC_LITERAL(3, 21, 16), // "indexScreenBlank"
QT_MOC_LITERAL(4, 38, 13), // "appendOidList"
QT_MOC_LITERAL(5, 52, 17), // "QList<OidCommand>"
QT_MOC_LITERAL(6, 70, 14), // "updateDataSlot"
QT_MOC_LITERAL(7, 85, 10), // "OidCommand"
QT_MOC_LITERAL(8, 96, 16), // "deleteOidCommand"
QT_MOC_LITERAL(9, 113, 10), // "roleSignal"
QT_MOC_LITERAL(10, 124, 2), // "id"
QT_MOC_LITERAL(11, 127, 8), // "rolename"
QT_MOC_LITERAL(12, 136, 10), // "QList<int>"
QT_MOC_LITERAL(13, 147, 5), // "txIDs"
QT_MOC_LITERAL(14, 153, 8), // "rs232Id1"
QT_MOC_LITERAL(15, 162, 8), // "rs232Id2"
QT_MOC_LITERAL(16, 171, 17), // "transmitterSignal"
QT_MOC_LITERAL(17, 189, 7), // "txIndex"
QT_MOC_LITERAL(18, 197, 15), // "maxFwdPowerWatt"
QT_MOC_LITERAL(19, 213, 17), // "alertFwdPowerWatt"
QT_MOC_LITERAL(20, 231, 19), // "warningFwdPowerWatt"
QT_MOC_LITERAL(21, 251, 9), // "alertRssi"
QT_MOC_LITERAL(22, 261, 11), // "warningRssi"
QT_MOC_LITERAL(23, 273, 8), // "interval"
QT_MOC_LITERAL(24, 282, 9), // "alertVSWR"
QT_MOC_LITERAL(25, 292, 11), // "warningVSWR"
QT_MOC_LITERAL(26, 304, 11), // "stationName"
QT_MOC_LITERAL(27, 316, 9), // "frequency"
QT_MOC_LITERAL(28, 326, 9), // "ipAddress"
QT_MOC_LITERAL(29, 336, 14), // "receive_enable"
QT_MOC_LITERAL(30, 351, 17), // "receive_ipaddress"
QT_MOC_LITERAL(31, 369, 3), // "oid"
QT_MOC_LITERAL(32, 373, 20), // "systemSettingsSignal"
QT_MOC_LITERAL(33, 394, 3), // "ntp"
QT_MOC_LITERAL(34, 398, 9), // "ntpServer"
QT_MOC_LITERAL(35, 408, 12), // "timeLocation"
QT_MOC_LITERAL(36, 421, 17), // "serialRadioSignal"
QT_MOC_LITERAL(37, 439, 7), // "ttyTHS1"
QT_MOC_LITERAL(38, 447, 7), // "ttyTHS2"
QT_MOC_LITERAL(39, 455, 13), // "networkSignal"
QT_MOC_LITERAL(40, 469, 13), // "interfaceName"
QT_MOC_LITERAL(41, 483, 10), // "dhcpmethod"
QT_MOC_LITERAL(42, 494, 9), // "ipaddress"
QT_MOC_LITERAL(43, 504, 6), // "subnet"
QT_MOC_LITERAL(44, 511, 7), // "gateway"
QT_MOC_LITERAL(45, 519, 6), // "pridns"
QT_MOC_LITERAL(46, 526, 6), // "secdns"
QT_MOC_LITERAL(47, 533, 19), // "roleSelectionSignal"
QT_MOC_LITERAL(48, 553, 22), // "networkSelectionSignal"
QT_MOC_LITERAL(49, 576, 16), // "pwdMonitorSignal"
QT_MOC_LITERAL(50, 593, 16), // "logoutTimeSignal"
QT_MOC_LITERAL(51, 610, 16), // "insertOidCommand"
QT_MOC_LITERAL(52, 627, 4), // "name"
QT_MOC_LITERAL(53, 632, 4), // "freq"
QT_MOC_LITERAL(54, 637, 4), // "rssi"
QT_MOC_LITERAL(55, 642, 16), // "updateOidCommand"
QT_MOC_LITERAL(56, 659, 20), // "deleteOidCommandById"
QT_MOC_LITERAL(57, 680, 10), // "updateRole"
QT_MOC_LITERAL(58, 691, 10), // "insertRole"
QT_MOC_LITERAL(59, 702, 10), // "deleteRole"
QT_MOC_LITERAL(60, 713, 17), // "insertTransmitter"
QT_MOC_LITERAL(61, 731, 17), // "updateTransmitter"
QT_MOC_LITERAL(62, 749, 17), // "deleteTransmitter"
QT_MOC_LITERAL(63, 767, 20), // "insertSystemSettings"
QT_MOC_LITERAL(64, 788, 20), // "updateSystemSettings"
QT_MOC_LITERAL(65, 809, 20), // "deleteSystemSettings"
QT_MOC_LITERAL(66, 830, 17), // "insertSerialRadio"
QT_MOC_LITERAL(67, 848, 17), // "updateSerialRadio"
QT_MOC_LITERAL(68, 866, 17), // "deleteSerialRadio"
QT_MOC_LITERAL(69, 884, 13), // "insertNetwork"
QT_MOC_LITERAL(70, 898, 13), // "updateNetwork"
QT_MOC_LITERAL(71, 912, 13), // "deleteNetwork"
QT_MOC_LITERAL(72, 926, 18), // "selectConfigTables"
QT_MOC_LITERAL(73, 945, 19), // "insertRoleSelection"
QT_MOC_LITERAL(74, 965, 6), // "roleId"
QT_MOC_LITERAL(75, 972, 19), // "updateRoleSelection"
QT_MOC_LITERAL(76, 992, 19), // "deleteRoleSelection"
QT_MOC_LITERAL(77, 1012, 22), // "insertNetworkSelection"
QT_MOC_LITERAL(78, 1035, 22), // "updateNetworkSelection"
QT_MOC_LITERAL(79, 1058, 22), // "deleteNetworkSelection"
QT_MOC_LITERAL(80, 1081, 16), // "insertPwdMonitor"
QT_MOC_LITERAL(81, 1098, 3), // "pwd"
QT_MOC_LITERAL(82, 1102, 16), // "updatePwdMonitor"
QT_MOC_LITERAL(83, 1119, 16), // "deletePwdMonitor"
QT_MOC_LITERAL(84, 1136, 17), // "insertLogoutTimer"
QT_MOC_LITERAL(85, 1154, 4), // "time"
QT_MOC_LITERAL(86, 1159, 17), // "updateLogoutTimer"
QT_MOC_LITERAL(87, 1177, 17) // "deleteLogoutTimer"

    },
    "Database\0mysqlError\0\0indexScreenBlank\0"
    "appendOidList\0QList<OidCommand>\0"
    "updateDataSlot\0OidCommand\0deleteOidCommand\0"
    "roleSignal\0id\0rolename\0QList<int>\0"
    "txIDs\0rs232Id1\0rs232Id2\0transmitterSignal\0"
    "txIndex\0maxFwdPowerWatt\0alertFwdPowerWatt\0"
    "warningFwdPowerWatt\0alertRssi\0warningRssi\0"
    "interval\0alertVSWR\0warningVSWR\0"
    "stationName\0frequency\0ipAddress\0"
    "receive_enable\0receive_ipaddress\0oid\0"
    "systemSettingsSignal\0ntp\0ntpServer\0"
    "timeLocation\0serialRadioSignal\0ttyTHS1\0"
    "ttyTHS2\0networkSignal\0interfaceName\0"
    "dhcpmethod\0ipaddress\0subnet\0gateway\0"
    "pridns\0secdns\0roleSelectionSignal\0"
    "networkSelectionSignal\0pwdMonitorSignal\0"
    "logoutTimeSignal\0insertOidCommand\0"
    "name\0freq\0rssi\0updateOidCommand\0"
    "deleteOidCommandById\0updateRole\0"
    "insertRole\0deleteRole\0insertTransmitter\0"
    "updateTransmitter\0deleteTransmitter\0"
    "insertSystemSettings\0updateSystemSettings\0"
    "deleteSystemSettings\0insertSerialRadio\0"
    "updateSerialRadio\0deleteSerialRadio\0"
    "insertNetwork\0updateNetwork\0deleteNetwork\0"
    "selectConfigTables\0insertRoleSelection\0"
    "roleId\0updateRoleSelection\0"
    "deleteRoleSelection\0insertNetworkSelection\0"
    "updateNetworkSelection\0deleteNetworkSelection\0"
    "insertPwdMonitor\0pwd\0updatePwdMonitor\0"
    "deletePwdMonitor\0insertLogoutTimer\0"
    "time\0updateLogoutTimer\0deleteLogoutTimer"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_Database[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
      45,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      14,       // signalCount

 // signals: name, argc, parameters, tag, flags
       1,    0,  239,    2, 0x06 /* Public */,
       3,    1,  240,    2, 0x06 /* Public */,
       4,    1,  243,    2, 0x06 /* Public */,
       6,    2,  246,    2, 0x06 /* Public */,
       8,    2,  251,    2, 0x06 /* Public */,
       9,    5,  256,    2, 0x06 /* Public */,
      16,   15,  267,    2, 0x06 /* Public */,
      32,    3,  298,    2, 0x06 /* Public */,
      36,    2,  305,    2, 0x06 /* Public */,
      39,    7,  310,    2, 0x06 /* Public */,
      47,    1,  325,    2, 0x06 /* Public */,
      48,    2,  328,    2, 0x06 /* Public */,
      49,    1,  333,    2, 0x06 /* Public */,
      50,    1,  336,    2, 0x06 /* Public */,

 // slots: name, argc, parameters, tag, flags
      51,    4,  339,    2, 0x0a /* Public */,
      55,    4,  348,    2, 0x0a /* Public */,
      56,    1,  357,    2, 0x0a /* Public */,
      57,    5,  360,    2, 0x0a /* Public */,
      58,    5,  371,    2, 0x0a /* Public */,
      59,    1,  382,    2, 0x0a /* Public */,
      60,   15,  385,    2, 0x0a /* Public */,
      61,   15,  416,    2, 0x0a /* Public */,
      62,    1,  447,    2, 0x0a /* Public */,
      63,    3,  450,    2, 0x0a /* Public */,
      64,    4,  457,    2, 0x0a /* Public */,
      65,    1,  466,    2, 0x0a /* Public */,
      66,    2,  469,    2, 0x0a /* Public */,
      67,    3,  474,    2, 0x0a /* Public */,
      68,    1,  481,    2, 0x0a /* Public */,
      69,    7,  484,    2, 0x0a /* Public */,
      70,    8,  499,    2, 0x0a /* Public */,
      71,    1,  516,    2, 0x0a /* Public */,
      72,    0,  519,    2, 0x0a /* Public */,
      73,    1,  520,    2, 0x0a /* Public */,
      75,    1,  523,    2, 0x0a /* Public */,
      76,    0,  526,    2, 0x0a /* Public */,
      77,    2,  527,    2, 0x0a /* Public */,
      78,    2,  532,    2, 0x0a /* Public */,
      79,    0,  537,    2, 0x0a /* Public */,
      80,    1,  538,    2, 0x0a /* Public */,
      82,    1,  541,    2, 0x0a /* Public */,
      83,    0,  544,    2, 0x0a /* Public */,
      84,    1,  545,    2, 0x0a /* Public */,
      86,    1,  548,    2, 0x0a /* Public */,
      87,    0,  551,    2, 0x0a /* Public */,

 // signals: parameters
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,    2,
    QMetaType::Void, 0x80000000 | 5,    2,
    QMetaType::Void, 0x80000000 | 7, QMetaType::Int,    2,    2,
    QMetaType::Void, 0x80000000 | 7, QMetaType::Int,    2,    2,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 12, QMetaType::Int, QMetaType::Int,   10,   11,   13,   14,   15,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   17,   18,   19,   20,   21,   22,   23,   24,   25,   26,   27,   28,   29,   30,   31,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString,   33,   34,   35,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   37,   38,
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   40,   41,   42,   43,   44,   45,   46,
    QMetaType::Void, QMetaType::Int,    2,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,    2,    2,
    QMetaType::Void, QMetaType::QString,    2,
    QMetaType::Void, QMetaType::Int,    2,

 // slots: parameters
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString,   10,   52,   53,   54,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString,   10,   52,   53,   54,
    QMetaType::Void, QMetaType::Int,   10,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 12, QMetaType::Int, QMetaType::Int,   10,   11,   13,   14,   15,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, 0x80000000 | 12, QMetaType::Int, QMetaType::Int,   10,   11,   13,   14,   15,
    QMetaType::Void, QMetaType::Int,   10,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   17,   18,   19,   20,   21,   22,   23,   24,   25,   26,   27,   28,   29,   30,   31,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::Int, QMetaType::Double, QMetaType::Double, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int, QMetaType::QString, QMetaType::Int,   17,   18,   19,   20,   21,   22,   23,   24,   25,   26,   27,   28,   29,   30,   31,
    QMetaType::Void, QMetaType::Int,   17,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString,   33,   34,   35,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::QString, QMetaType::QString,   10,   33,   34,   35,
    QMetaType::Void, QMetaType::Int,   10,
    QMetaType::Void, QMetaType::Int, QMetaType::Int,   37,   38,
    QMetaType::Void, QMetaType::Int, QMetaType::Int, QMetaType::Int,   10,   37,   38,
    QMetaType::Void, QMetaType::Int,   10,
    QMetaType::Void, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   40,   41,   42,   43,   44,   45,   46,
    QMetaType::Void, QMetaType::Int, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   10,   40,   41,   42,   43,   44,   45,   46,
    QMetaType::Void, QMetaType::Int,   10,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   74,
    QMetaType::Void, QMetaType::Int,   74,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,   74,   52,
    QMetaType::Void, QMetaType::Int, QMetaType::QString,   74,   52,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   81,
    QMetaType::Void, QMetaType::QString,   81,
    QMetaType::Void,
    QMetaType::Void, QMetaType::Int,   85,
    QMetaType::Void, QMetaType::Int,   85,
    QMetaType::Void,

       0        // eod
};

void Database::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<Database *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->mysqlError(); break;
        case 1: _t->indexScreenBlank((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 2: _t->appendOidList((*reinterpret_cast< QList<OidCommand>(*)>(_a[1]))); break;
        case 3: _t->updateDataSlot((*reinterpret_cast< OidCommand(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 4: _t->deleteOidCommand((*reinterpret_cast< OidCommand(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 5: _t->roleSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 6: _t->transmitterSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 7: _t->systemSettingsSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3]))); break;
        case 8: _t->serialRadioSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 9: _t->networkSignal((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7]))); break;
        case 10: _t->roleSelectionSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 11: _t->networkSelectionSignal((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 12: _t->pwdMonitorSignal((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 13: _t->logoutTimeSignal((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 14: _t->insertOidCommand((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4]))); break;
        case 15: _t->updateOidCommand((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4]))); break;
        case 16: _t->deleteOidCommandById((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 17: _t->updateRole((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 18: _t->insertRole((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QList<int>(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< int(*)>(_a[5]))); break;
        case 19: _t->deleteRole((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 20: _t->insertTransmitter((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 21: _t->updateTransmitter((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3])),(*reinterpret_cast< int(*)>(_a[4])),(*reinterpret_cast< double(*)>(_a[5])),(*reinterpret_cast< double(*)>(_a[6])),(*reinterpret_cast< int(*)>(_a[7])),(*reinterpret_cast< double(*)>(_a[8])),(*reinterpret_cast< double(*)>(_a[9])),(*reinterpret_cast< const QString(*)>(_a[10])),(*reinterpret_cast< int(*)>(_a[11])),(*reinterpret_cast< const QString(*)>(_a[12])),(*reinterpret_cast< int(*)>(_a[13])),(*reinterpret_cast< const QString(*)>(_a[14])),(*reinterpret_cast< int(*)>(_a[15]))); break;
        case 22: _t->deleteTransmitter((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 23: _t->insertSystemSettings((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3]))); break;
        case 24: _t->updateSystemSettings((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4]))); break;
        case 25: _t->deleteSystemSettings((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 26: _t->insertSerialRadio((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2]))); break;
        case 27: _t->updateSerialRadio((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< int(*)>(_a[2])),(*reinterpret_cast< int(*)>(_a[3]))); break;
        case 28: _t->deleteSerialRadio((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 29: _t->insertNetwork((*reinterpret_cast< const QString(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7]))); break;
        case 30: _t->updateNetwork((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< const QString(*)>(_a[2])),(*reinterpret_cast< const QString(*)>(_a[3])),(*reinterpret_cast< const QString(*)>(_a[4])),(*reinterpret_cast< const QString(*)>(_a[5])),(*reinterpret_cast< const QString(*)>(_a[6])),(*reinterpret_cast< const QString(*)>(_a[7])),(*reinterpret_cast< const QString(*)>(_a[8]))); break;
        case 31: _t->deleteNetwork((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 32: _t->selectConfigTables(); break;
        case 33: _t->insertRoleSelection((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 34: _t->updateRoleSelection((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 35: _t->deleteRoleSelection(); break;
        case 36: _t->insertNetworkSelection((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 37: _t->updateNetworkSelection((*reinterpret_cast< int(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 38: _t->deleteNetworkSelection(); break;
        case 39: _t->insertPwdMonitor((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 40: _t->updatePwdMonitor((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 41: _t->deletePwdMonitor(); break;
        case 42: _t->insertLogoutTimer((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 43: _t->updateLogoutTimer((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 44: _t->deleteLogoutTimer(); break;
        default: ;
        }
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        switch (_id) {
        default: *reinterpret_cast<int*>(_a[0]) = -1; break;
        case 5:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        case 17:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        case 18:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 2:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QList<int> >(); break;
            }
            break;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (Database::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::mysqlError)) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (Database::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::indexScreenBlank)) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (Database::*)(QList<OidCommand> );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::appendOidList)) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (Database::*)(OidCommand , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::updateDataSlot)) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (Database::*)(OidCommand , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::deleteOidCommand)) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (Database::*)(int , const QString & , const QList<int> & , int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::roleSignal)) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (Database::*)(int , int , int , int , double , double , int , double , double , const QString & , int , const QString & , int , const QString & , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::transmitterSignal)) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (Database::*)(int , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::systemSettingsSignal)) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (Database::*)(int , int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::serialRadioSignal)) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (Database::*)(const QString & , const QString & , const QString & , const QString & , const QString & , const QString & , const QString & );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::networkSignal)) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (Database::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::roleSelectionSignal)) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (Database::*)(int , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::networkSelectionSignal)) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (Database::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::pwdMonitorSignal)) {
                *result = 12;
                return;
            }
        }
        {
            using _t = void (Database::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&Database::logoutTimeSignal)) {
                *result = 13;
                return;
            }
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject Database::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_Database.data,
    qt_meta_data_Database,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *Database::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Database::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_Database.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Database::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 45)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 45;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 45)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 45;
    }
    return _id;
}

// SIGNAL 0
void Database::mysqlError()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void Database::indexScreenBlank(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 1, _a);
}

// SIGNAL 2
void Database::appendOidList(QList<OidCommand> _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 2, _a);
}

// SIGNAL 3
void Database::updateDataSlot(OidCommand _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 3, _a);
}

// SIGNAL 4
void Database::deleteOidCommand(OidCommand _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 4, _a);
}

// SIGNAL 5
void Database::roleSignal(int _t1, const QString & _t2, const QList<int> & _t3, int _t4, int _t5)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))) };
    QMetaObject::activate(this, &staticMetaObject, 5, _a);
}

// SIGNAL 6
void Database::transmitterSignal(int _t1, int _t2, int _t3, int _t4, double _t5, double _t6, int _t7, double _t8, double _t9, const QString & _t10, int _t11, const QString & _t12, int _t13, const QString & _t14, int _t15)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t8))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t9))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t10))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t11))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t12))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t13))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t14))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t15))) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void Database::systemSettingsSignal(int _t1, const QString & _t2, const QString & _t3)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void Database::serialRadioSignal(int _t1, int _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}

// SIGNAL 9
void Database::networkSignal(const QString & _t1, const QString & _t2, const QString & _t3, const QString & _t4, const QString & _t5, const QString & _t6, const QString & _t7)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))) };
    QMetaObject::activate(this, &staticMetaObject, 9, _a);
}

// SIGNAL 10
void Database::roleSelectionSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 10, _a);
}

// SIGNAL 11
void Database::networkSelectionSignal(int _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 11, _a);
}

// SIGNAL 12
void Database::pwdMonitorSignal(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 12, _a);
}

// SIGNAL 13
void Database::logoutTimeSignal(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 13, _a);
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
