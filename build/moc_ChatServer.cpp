/****************************************************************************
** Meta object code from reading C++ file 'ChatServer.h'
**
** Created by: The Qt Meta Object Compiler version 67 (Qt 5.15.2)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <memory>
#include "../ChatServer.h"
#include <QtCore/qbytearray.h>
#include <QtCore/qmetatype.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'ChatServer.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 67
#error "This file was generated using the moc from 5.15.2. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

QT_BEGIN_MOC_NAMESPACE
QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
struct qt_meta_stringdata_ChatServer_t {
    QByteArrayData data[46];
    char stringdata0[534];
};
#define QT_MOC_LITERAL(idx, ofs, len) \
    Q_STATIC_BYTE_ARRAY_DATA_HEADER_INITIALIZER_WITH_OFFSET(len, \
    qptrdiff(offsetof(qt_meta_stringdata_ChatServer_t, stringdata0) + ofs \
        - idx * sizeof(QByteArrayData)) \
    )
static const qt_meta_stringdata_ChatServer_t qt_meta_stringdata_ChatServer = {
    {
QT_MOC_LITERAL(0, 0, 10), // "ChatServer"
QT_MOC_LITERAL(1, 11, 9), // "connected"
QT_MOC_LITERAL(2, 21, 0), // ""
QT_MOC_LITERAL(3, 22, 11), // "QWebSocket*"
QT_MOC_LITERAL(4, 34, 9), // "newClient"
QT_MOC_LITERAL(5, 44, 13), // "newConnection"
QT_MOC_LITERAL(6, 58, 9), // "menuIndex"
QT_MOC_LITERAL(7, 68, 17), // "newCommandProcess"
QT_MOC_LITERAL(8, 86, 7), // "command"
QT_MOC_LITERAL(9, 94, 7), // "pSender"
QT_MOC_LITERAL(10, 102, 18), // "onNumClientChanged"
QT_MOC_LITERAL(11, 121, 9), // "numclient"
QT_MOC_LITERAL(12, 131, 14), // "updateFirmware"
QT_MOC_LITERAL(13, 146, 15), // "updateNTPServer"
QT_MOC_LITERAL(14, 162, 5), // "value"
QT_MOC_LITERAL(15, 168, 18), // "setcurrentDatetime"
QT_MOC_LITERAL(16, 187, 11), // "setLocation"
QT_MOC_LITERAL(17, 199, 13), // "updateNetwork"
QT_MOC_LITERAL(18, 213, 10), // "dhcpmethod"
QT_MOC_LITERAL(19, 224, 9), // "ipaddress"
QT_MOC_LITERAL(20, 234, 6), // "subnet"
QT_MOC_LITERAL(21, 241, 7), // "gateway"
QT_MOC_LITERAL(22, 249, 6), // "pridns"
QT_MOC_LITERAL(23, 256, 6), // "secdns"
QT_MOC_LITERAL(24, 263, 9), // "ntpserver"
QT_MOC_LITERAL(25, 273, 14), // "restartnetwork"
QT_MOC_LITERAL(26, 288, 14), // "getMonitorPage"
QT_MOC_LITERAL(27, 303, 14), // "getNetworkPage"
QT_MOC_LITERAL(28, 318, 10), // "getThruLan"
QT_MOC_LITERAL(29, 329, 7), // "getRole"
QT_MOC_LITERAL(30, 337, 13), // "getSystemPage"
QT_MOC_LITERAL(31, 351, 17), // "updateTransmitter"
QT_MOC_LITERAL(32, 369, 7), // "message"
QT_MOC_LITERAL(33, 377, 10), // "updateRole"
QT_MOC_LITERAL(34, 388, 11), // "iComMessage"
QT_MOC_LITERAL(35, 400, 8), // "ApplyCal"
QT_MOC_LITERAL(36, 409, 7), // "radioID"
QT_MOC_LITERAL(37, 417, 10), // "newCommand"
QT_MOC_LITERAL(38, 428, 7), // "qmlJson"
QT_MOC_LITERAL(39, 436, 7), // "ttyTHSx"
QT_MOC_LITERAL(40, 444, 11), // "sendMessage"
QT_MOC_LITERAL(41, 456, 15), // "onNewConnection"
QT_MOC_LITERAL(42, 472, 14), // "processMessage"
QT_MOC_LITERAL(43, 487, 18), // "socketDisconnected"
QT_MOC_LITERAL(44, 506, 14), // "commandProcess"
QT_MOC_LITERAL(45, 521, 12) // "sentToserial"

    },
    "ChatServer\0connected\0\0QWebSocket*\0"
    "newClient\0newConnection\0menuIndex\0"
    "newCommandProcess\0command\0pSender\0"
    "onNumClientChanged\0numclient\0"
    "updateFirmware\0updateNTPServer\0value\0"
    "setcurrentDatetime\0setLocation\0"
    "updateNetwork\0dhcpmethod\0ipaddress\0"
    "subnet\0gateway\0pridns\0secdns\0ntpserver\0"
    "restartnetwork\0getMonitorPage\0"
    "getNetworkPage\0getThruLan\0getRole\0"
    "getSystemPage\0updateTransmitter\0message\0"
    "updateRole\0iComMessage\0ApplyCal\0radioID\0"
    "newCommand\0qmlJson\0ttyTHSx\0sendMessage\0"
    "onNewConnection\0processMessage\0"
    "socketDisconnected\0commandProcess\0"
    "sentToserial"
};
#undef QT_MOC_LITERAL

static const uint qt_meta_data_ChatServer[] = {

 // content:
       8,       // revision
       0,       // classname
       0,    0, // classinfo
      26,   14, // methods
       0,    0, // properties
       0,    0, // enums/sets
       0,    0, // constructors
       0,       // flags
      20,       // signalCount

 // signals: name, argc, parameters, tag, flags
       1,    1,  144,    2, 0x06 /* Public */,
       5,    2,  147,    2, 0x06 /* Public */,
       7,    2,  152,    2, 0x06 /* Public */,
      10,    1,  157,    2, 0x06 /* Public */,
      12,    0,  160,    2, 0x06 /* Public */,
      13,    1,  161,    2, 0x06 /* Public */,
      15,    1,  164,    2, 0x06 /* Public */,
      16,    1,  167,    2, 0x06 /* Public */,
      17,    7,  170,    2, 0x06 /* Public */,
      25,    0,  185,    2, 0x06 /* Public */,
      26,    1,  186,    2, 0x06 /* Public */,
      27,    1,  189,    2, 0x06 /* Public */,
      28,    1,  192,    2, 0x06 /* Public */,
      29,    1,  195,    2, 0x06 /* Public */,
      30,    1,  198,    2, 0x06 /* Public */,
      31,    1,  201,    2, 0x06 /* Public */,
      33,    1,  204,    2, 0x06 /* Public */,
      34,    1,  207,    2, 0x06 /* Public */,
      35,    2,  210,    2, 0x06 /* Public */,
      37,    2,  215,    2, 0x06 /* Public */,

 // slots: name, argc, parameters, tag, flags
      40,    2,  220,    2, 0x08 /* Private */,
      41,    0,  225,    2, 0x08 /* Private */,
      42,    1,  226,    2, 0x08 /* Private */,
      43,    0,  229,    2, 0x08 /* Private */,
      44,    2,  230,    2, 0x08 /* Private */,
      45,    2,  235,    2, 0x08 /* Private */,

 // signals: parameters
    QMetaType::Void, 0x80000000 | 3,    4,
    QMetaType::Void, QMetaType::QString, 0x80000000 | 3,    6,    4,
    QMetaType::Void, QMetaType::QJsonObject, 0x80000000 | 3,    8,    9,
    QMetaType::Void, QMetaType::Int,   11,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   14,
    QMetaType::Void, QMetaType::QString,   14,
    QMetaType::Void, QMetaType::QString,   14,
    QMetaType::Void, QMetaType::UChar, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString, QMetaType::QString,   18,   19,   20,   21,   22,   23,   24,
    QMetaType::Void,
    QMetaType::Void, 0x80000000 | 3,    9,
    QMetaType::Void, 0x80000000 | 3,    9,
    QMetaType::Void, 0x80000000 | 3,    9,
    QMetaType::Void, 0x80000000 | 3,    9,
    QMetaType::Void, 0x80000000 | 3,    9,
    QMetaType::Void, QMetaType::QString,   32,
    QMetaType::Void, QMetaType::QString,   32,
    QMetaType::Void, QMetaType::QString,   32,
    QMetaType::Void, QMetaType::UChar, QMetaType::QString,   36,   32,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   38,   39,

 // slots: parameters
    QMetaType::Void, QMetaType::QString, 0x80000000 | 3,    2,    2,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString,   32,
    QMetaType::Void,
    QMetaType::Void, QMetaType::QString, 0x80000000 | 3,   32,    9,
    QMetaType::Void, QMetaType::QString, QMetaType::QString,   38,   39,

       0        // eod
};

void ChatServer::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    if (_c == QMetaObject::InvokeMetaMethod) {
        auto *_t = static_cast<ChatServer *>(_o);
        Q_UNUSED(_t)
        switch (_id) {
        case 0: _t->connected((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 1: _t->newConnection((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QWebSocket*(*)>(_a[2]))); break;
        case 2: _t->newCommandProcess((*reinterpret_cast< QJsonObject(*)>(_a[1])),(*reinterpret_cast< QWebSocket*(*)>(_a[2]))); break;
        case 3: _t->onNumClientChanged((*reinterpret_cast< int(*)>(_a[1]))); break;
        case 4: _t->updateFirmware(); break;
        case 5: _t->updateNTPServer((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 6: _t->setcurrentDatetime((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 7: _t->setLocation((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 8: _t->updateNetwork((*reinterpret_cast< quint8(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2])),(*reinterpret_cast< QString(*)>(_a[3])),(*reinterpret_cast< QString(*)>(_a[4])),(*reinterpret_cast< QString(*)>(_a[5])),(*reinterpret_cast< QString(*)>(_a[6])),(*reinterpret_cast< QString(*)>(_a[7]))); break;
        case 9: _t->restartnetwork(); break;
        case 10: _t->getMonitorPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 11: _t->getNetworkPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 12: _t->getThruLan((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 13: _t->getRole((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 14: _t->getSystemPage((*reinterpret_cast< QWebSocket*(*)>(_a[1]))); break;
        case 15: _t->updateTransmitter((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 16: _t->updateRole((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 17: _t->iComMessage((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 18: _t->ApplyCal((*reinterpret_cast< quint8(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 19: _t->newCommand((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        case 20: _t->sendMessage((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QWebSocket*(*)>(_a[2]))); break;
        case 21: _t->onNewConnection(); break;
        case 22: _t->processMessage((*reinterpret_cast< QString(*)>(_a[1]))); break;
        case 23: _t->socketDisconnected(); break;
        case 24: _t->commandProcess((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QWebSocket*(*)>(_a[2]))); break;
        case 25: _t->sentToserial((*reinterpret_cast< QString(*)>(_a[1])),(*reinterpret_cast< QString(*)>(_a[2]))); break;
        default: ;
        }
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        switch (_id) {
        default: *reinterpret_cast<int*>(_a[0]) = -1; break;
        case 0:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 1:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 1:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 2:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 1:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 10:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 11:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 12:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 13:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 14:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 0:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 20:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 1:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        case 24:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<int*>(_a[0]) = -1; break;
            case 1:
                *reinterpret_cast<int*>(_a[0]) = qRegisterMetaType< QWebSocket* >(); break;
            }
            break;
        }
    } else if (_c == QMetaObject::IndexOfMethod) {
        int *result = reinterpret_cast<int *>(_a[0]);
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::connected)) {
                *result = 0;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString , QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::newConnection)) {
                *result = 1;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QJsonObject , QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::newCommandProcess)) {
                *result = 2;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(int );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::onNumClientChanged)) {
                *result = 3;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::updateFirmware)) {
                *result = 4;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::updateNTPServer)) {
                *result = 5;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::setcurrentDatetime)) {
                *result = 6;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::setLocation)) {
                *result = 7;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(quint8 , QString , QString , QString , QString , QString , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::updateNetwork)) {
                *result = 8;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)();
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::restartnetwork)) {
                *result = 9;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::getMonitorPage)) {
                *result = 10;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::getNetworkPage)) {
                *result = 11;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::getThruLan)) {
                *result = 12;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::getRole)) {
                *result = 13;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QWebSocket * );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::getSystemPage)) {
                *result = 14;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::updateTransmitter)) {
                *result = 15;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::updateRole)) {
                *result = 16;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::iComMessage)) {
                *result = 17;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(quint8 , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::ApplyCal)) {
                *result = 18;
                return;
            }
        }
        {
            using _t = void (ChatServer::*)(QString , QString );
            if (*reinterpret_cast<_t *>(_a[1]) == static_cast<_t>(&ChatServer::newCommand)) {
                *result = 19;
                return;
            }
        }
    }
}

QT_INIT_METAOBJECT const QMetaObject ChatServer::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_meta_stringdata_ChatServer.data,
    qt_meta_data_ChatServer,
    qt_static_metacall,
    nullptr,
    nullptr
} };


const QMetaObject *ChatServer::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *ChatServer::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_meta_stringdata_ChatServer.stringdata0))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int ChatServer::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 26)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 26;
    } else if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 26)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 26;
    }
    return _id;
}

// SIGNAL 0
void ChatServer::connected(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 0, _a);
}

// SIGNAL 1
void ChatServer::newConnection(QString _t1, QWebSocket * _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 1, _a);
}

// SIGNAL 2
void ChatServer::newCommandProcess(QJsonObject _t1, QWebSocket * _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 2, _a);
}

// SIGNAL 3
void ChatServer::onNumClientChanged(int _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 3, _a);
}

// SIGNAL 4
void ChatServer::updateFirmware()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void ChatServer::updateNTPServer(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 5, _a);
}

// SIGNAL 6
void ChatServer::setcurrentDatetime(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 6, _a);
}

// SIGNAL 7
void ChatServer::setLocation(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 7, _a);
}

// SIGNAL 8
void ChatServer::updateNetwork(quint8 _t1, QString _t2, QString _t3, QString _t4, QString _t5, QString _t6, QString _t7)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t3))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t4))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t5))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t6))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t7))) };
    QMetaObject::activate(this, &staticMetaObject, 8, _a);
}

// SIGNAL 9
void ChatServer::restartnetwork()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}

// SIGNAL 10
void ChatServer::getMonitorPage(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 10, _a);
}

// SIGNAL 11
void ChatServer::getNetworkPage(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 11, _a);
}

// SIGNAL 12
void ChatServer::getThruLan(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 12, _a);
}

// SIGNAL 13
void ChatServer::getRole(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 13, _a);
}

// SIGNAL 14
void ChatServer::getSystemPage(QWebSocket * _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 14, _a);
}

// SIGNAL 15
void ChatServer::updateTransmitter(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 15, _a);
}

// SIGNAL 16
void ChatServer::updateRole(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 16, _a);
}

// SIGNAL 17
void ChatServer::iComMessage(QString _t1)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))) };
    QMetaObject::activate(this, &staticMetaObject, 17, _a);
}

// SIGNAL 18
void ChatServer::ApplyCal(quint8 _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 18, _a);
}

// SIGNAL 19
void ChatServer::newCommand(QString _t1, QString _t2)
{
    void *_a[] = { nullptr, const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t1))), const_cast<void*>(reinterpret_cast<const void*>(std::addressof(_t2))) };
    QMetaObject::activate(this, &staticMetaObject, 19, _a);
}
QT_WARNING_POP
QT_END_MOC_NAMESPACE
