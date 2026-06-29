#include "MainWindow.h"
#include <ctime>
#include <cstdlib>
using namespace std;

bool MainWindow::hasWifiFeature() const
{
#ifdef IVIEW_HAS_WIFI
    return true;
#else
    return false;
#endif
}

bool MainWindow::has5gFeature() const
{
#ifdef IVIEW_HAS_5G
    return true;
#else
    return false;
#endif
}

MainWindow::MainWindow(QObject *parent) : QObject(parent)
{
    system("update-locale LC_TIME=POSIX");
    // system("depmod -a > /dev/null 2>&1 &");
    // system("insmod 8188eu.ko > /dev/null 2>&1 &");
    system("mkdir -p /etc/RFPowerMonitor/");
    system("systemctl daemon-reload");
    // system("rmmod r8188eu rtl8xxxu 88x2bu > /dev/null 2>&1 &");
    // system("systemctl stop iComSerialController1.service");
    // system("systemctl stop iComSerialController2.service");
    system("sh /usr/local/bin/noblank.sh");
    testDataLoggerTimer = new QTimer(this);
    getCurrentDateTime = new QTimer(this);
    systemAndNetwork = new NetWorkMng ;
    chatServer = new ChatServer(1234);

    //SNMP
    walker = new SnmpWalker();

    connect(walker, &SnmpWalker::entryFound,
            this, &MainWindow::onSnmpEntryFound);
    connect(walker, &SnmpWalker::walkFinished,
            this, &MainWindow::onSnmpFinished);
    connect(walker, &SnmpWalker::walkError,
            this, &MainWindow::onSnmpError);
    connect(this, &MainWindow::snmpget,
            walker, &SnmpWalker::get);

    //QTimer
    setTimeHWClock = new QTimer();
    getIndexTimer = new QTimer();
    turnOffWifi = new QTimer();
    getSNMP = new QTimer();

    BacklightDisplay = new newGPIOClass(DISPLAYOFFPIN);

#ifdef IVIEW_HAS_WIFI
    WifiPin = new newGPIOClass(WIFI);
    Wifiwake = new newGPIOClass(WIFI_WAKE);
    Wifidis = new newGPIOClass(WIFI_DIS);
    Wifiact = new newGPIOClass(WIFI_ACT);
#endif

    myDatabase = new Database("RFPowerMonitors","userData","Ifz8zean6868**","localhost",this);

    //gpio
    if(!BacklightDisplay->requestOutput()){
        qWarning() << "BacklightDisplay requestOutput fails!";
    }

#ifdef IVIEW_HAS_WIFI
    if(WifiPin && !WifiPin->requestOutput()){
        qWarning() << "WifiPin requestOutput fails!";
    }
    if(Wifiwake && !Wifiwake->requestOutput()){
        qWarning() << "Wifiwake requestOutput fails!";
    }
    if(Wifidis && !Wifidis->requestOutput()){
        qWarning() << "Wifidis requestOutput fails!";
    }
    if(Wifiact && !Wifiact->requestOutput()){
        qWarning() << "Wifiact requestOutput fails!";
    }
#endif

    // QThread::msleep(500);
    BacklightDisplay->setValue(1);

#ifdef IVIEW_HAS_WIFI
    if (WifiPin) WifiPin->setValue(0);
    if (Wifiwake) Wifiwake->setValue(0);
    if (Wifidis) Wifidis->setValue(0);
    if (Wifiact) Wifiact->setValue(0);
    QThread::msleep(500);
    if (WifiPin) WifiPin->setValue(1);
    if (Wifiwake) Wifiwake->setValue(1);
    if (Wifidis) Wifidis->setValue(1);
    if (Wifiact) Wifiact->setValue(1);
#endif

    testDataLoggerTimer->start(5000);
    connect(testDataLoggerTimer,SIGNAL(timeout()),this,SLOT(timerProcess()));

    // connect(systemAndNetwork,SIGNAL(restartNetwork()),systemAndNetwork,SLOT(resetNetwork2()));
    connect(systemAndNetwork,SIGNAL(newAddress()),this,SLOT(updateNewAddress()));

    connect(chatServer,SIGNAL(updateNetwork(quint8,QString,QString,QString,QString,QString,QString)),this,SLOT(updateNetwork(quint8 , QString , QString , QString , QString , QString ,QString )));
    connect(chatServer,SIGNAL(ApplyCal(quint8 , QString )),this,SLOT(ApplyCal(quint8 , QString )));
    connect(chatServer,SIGNAL(restartnetwork()),this,SLOT(restartnetwork()));
    connect(chatServer,SIGNAL(updateNTPServer(QString )),this,SLOT(updateNTPServer(QString )));
    connect(chatServer,SIGNAL(setcurrentDatetime(QString )),this,SLOT(setcurrentDatetime(QString )));
    connect(chatServer,SIGNAL(setLocation(QString )),this,SLOT(setLocation(QString )));
    connect(getCurrentDateTime,SIGNAL(timeout()),this,SLOT(broadcastCurrentDateTime()));
    connect(chatServer,SIGNAL(getMonitorPage(QWebSocket *)),this,SLOT(getMonitorPage(QWebSocket *)));
    connect(chatServer,SIGNAL(getNetworkPage(QWebSocket *)),this,SLOT(getNetworkPage(QWebSocket *)));
    connect(chatServer,SIGNAL(getSystemPage(QWebSocket *)),this,SLOT(getSystemPage(QWebSocket *)));
    connect(chatServer,SIGNAL(getThruLan(QWebSocket *)),this,SLOT(getThruLan(QWebSocket *)));
    connect(chatServer,SIGNAL(getOid(QWebSocket *)),this,SLOT(getOid(QWebSocket *)));
    connect(chatServer,SIGNAL(getRole(QWebSocket *)),this,SLOT(getRole(QWebSocket *)));
    connect(chatServer,SIGNAL(updateFirmware()),this,SLOT(updateFirmware()));
    connect(chatServer,SIGNAL(updateTransmitter(QString)),this,SLOT(cppSubmitTextFiled(QString)));
    connect(chatServer,SIGNAL(updateRole(QString)),this,SLOT(cppSubmitTextFiled(QString)));
    connect(chatServer,SIGNAL(iComMessage(QString)),this,SLOT(sendtoqml(QString)));
    connect(this,SIGNAL(sentToserial(QString,QString)),chatServer,SLOT(sentToserial(QString,QString)));
    connect(chatServer,SIGNAL(connected(QWebSocket *)),this,SLOT(connectedServer(QWebSocket *)));

    //database
    connect(myDatabase,SIGNAL(indexScreenBlank(int)),this,SLOT(indexScreenBlank(int)));
    connect(myDatabase,SIGNAL(appendOidList(QList<OidCommand>)),this,SLOT(appendOidList(QList<OidCommand>)));
    connect(myDatabase,SIGNAL(updateDataSlot(OidCommand,int)),this,SLOT(updateDataSlot(OidCommand,int)));
    connect(myDatabase,SIGNAL(deleteOidCommand(OidCommand,int)),this,SLOT(deleteOidCommand(OidCommand,int)));
    connect(myDatabase, &Database::roleSignal,this, &MainWindow::roleSlot);
    connect(myDatabase, &Database::transmitterSignal,this, &MainWindow::transmitterSlot);
    connect(myDatabase, &Database::systemSettingsSignal,this, &MainWindow::systemSettingsSlot);
    connect(myDatabase, &Database::serialRadioSignal,this, &MainWindow::serialRadioSlot);
    connect(myDatabase, &Database::networkSignal,this, &MainWindow::networkSlot);
    connect(myDatabase, &Database::roleSelectionSignal,this, &MainWindow::roleSelectionSlot);
    connect(myDatabase, &Database::networkSelectionSignal,this, &MainWindow::networkSelectionSlot);
    connect(myDatabase, &Database::pwdMonitorSignal,this, &MainWindow::pwdMonitorSlot);
    connect(myDatabase, &Database::logoutTimeSignal,this, &MainWindow::logoutTimeSignal);
    connect(myDatabase,&Database::initTransmitteVal,this, &MainWindow::initTransmitteVal);

    //this
    connect(this,&MainWindow::deleteOidCommandById,myDatabase,&Database::deleteOidCommandById);
    connect(this,&MainWindow::insertOidCommand,myDatabase,&Database::insertOidCommand);
    connect(this,&MainWindow::updateOidCommand,myDatabase,&Database::updateOidCommand);

    connect(this,&MainWindow::updateRoleSignal,myDatabase,&Database::updateRole);
    connect(this,&MainWindow::insertRoleSignal,myDatabase,&Database::insertRole);
    connect(this,&MainWindow::deleteRoleSignal,myDatabase,&Database::deleteRole);

    connect(this,&MainWindow::insertTransmitterSignal,myDatabase,&Database::insertTransmitter);
    connect(this,&MainWindow::updateTransmitterSignal,myDatabase,&Database::updateTransmitter);
    connect(this,&MainWindow::deleteTransmitterSignal,myDatabase,&Database::deleteTransmitter);

    connect(this,&MainWindow::insertSystemSettingsSignal,myDatabase,&Database::insertSystemSettings);
    connect(this,&MainWindow::updateSystemSettingsSignal,myDatabase,&Database::updateSystemSettings);
    connect(this,&MainWindow::deleteSystemSettingsSignal,myDatabase,&Database::deleteSystemSettings);

    connect(this,&MainWindow::insertSerialRadioSignal,myDatabase,&Database::insertSerialRadio);
    connect(this,&MainWindow::updateSerialRadioSignal,myDatabase,&Database::updateSerialRadio);
    connect(this,&MainWindow::deleteSerialRadioSignal,myDatabase,&Database::deleteSerialRadio);

    connect(this,&MainWindow::insertNetworkSignal,myDatabase,&Database::insertNetwork);
    connect(this,&MainWindow::updateNetworkSignal,myDatabase,&Database::updateNetwork);
    connect(this,&MainWindow::deleteNetworkSignal,myDatabase,&Database::deleteNetwork);

    connect(this,&MainWindow::insertRoleSelectionSignal,myDatabase,&Database::insertRoleSelection);
    connect(this,&MainWindow::updateRoleSelectionSignal,myDatabase,&Database::updateRoleSelection);
    connect(this,&MainWindow::deleteRoleSelectionSignal,myDatabase,&Database::deleteRoleSelection);


    connect(this,&MainWindow::insertNetworkSelectionSignal,myDatabase,&Database::insertNetworkSelection);
    connect(this,&MainWindow::updateNetworkSelectionSignal,myDatabase,&Database::updateNetworkSelection);
    connect(this,&MainWindow::deleteNetworkSelectionSignal,myDatabase,&Database::deleteNetworkSelection);

    //network
#ifdef IVIEW_HAS_WIFI
    connect(systemAndNetwork,SIGNAL(wifiAddress(phyNetwork)),this,SLOT(wifiAddressSlot(phyNetwork)));
#endif

    //qtimer
    connect(setTimeHWClock, SIGNAL(timeout()), this, SLOT(setTimeHWClockSlot()));
    connect(getIndexTimer, SIGNAL(timeout()), this, SLOT(getIndexTimerSlot()));
    connect(getSNMP, SIGNAL(timeout()), this, SLOT(receiveLoop()));
    connect(turnOffWifi, SIGNAL(timeout()), this, SLOT(turnOffWifiSlot()));

    // QString modeNetwork = systemAndNetwork->getConnectedWifiSSID();
    // systemAndNetwork->getPhyNetwork("wlan0");
    // emit insertNetworkSelectionSignal(2,"hotspot");

    getTimezone();
    setHwclockFromSystem();
    getCurrentDateTime->start(2000);
    setTimeHWClock->start(1000*60*5);
    getIndexTimer->setSingleShot(true);
    turnOffWifi->setSingleShot(true);
    myDatabase->insertPwdMonitor("11111");
    myDatabase->insertLogoutTimer(0);
    myDatabase->selectOidCommands();
    myDatabase->selectConfigTables();
    myDatabase->selectTransmitter();

    // QString ip, gw, prefix;
    // systemAndNetwork->getNetworkInfo("eth0",ip,gw,prefix);
    // quint32 mask = (0xFFFFFFFF << (32 - systemAndNetwork->lan.subnet.toInt())) & 0xFFFFFFFF;

    // QString subnet = QString("%1.%2.%3.%4")
    //                      .arg((mask >> 24) & 0xFF)
    //                      .arg((mask >> 16) & 0xFF)
    //                      .arg((mask >> 8) & 0xFF)
    //                      .arg(mask & 0xFF);

    // qDebug() << "IP Address:" << systemAndNetwork->lan.ipaddress;
    // qDebug() << "Gateway:"    << subnet;
    // qDebug() << "Subnet Mask:" << systemAndNetwork->lan.gateway;

    // eth0.ipaddress = systemAndNetwork->lan.ipaddress;
    // eth0.subnet = subnet;
    // eth0.gateway = systemAndNetwork->lan.gateway;
    // eth0.pridns = "";
    // eth0.secdns = "";
    // emit updateNetworkSignal(1,"eth0","off",eth0.ipaddress,eth0.subnet,eth0.gateway,"","");

    //  system("systemctl restart WiFiManagerWithNMCli.service");
#ifdef IVIEW_HAS_WIFI
    turnOffWifi->start(10000);
#endif
    getIndexTimer->start(1000);

    // QThread::msleep(500);
    // WifiPin->setValue(1);
    // Wifiwake->setValue(0);
    // Wifidis->setValue(0);
    // Wifiact->setValue(0);
    // QThread::msleep(500);
    // WifiPin->setValue(0);
    // Wifiwake->setValue(1);
    // Wifidis->setValue(1);
    // Wifiact->setValue(1);
    // system("nmcli radio wifi on");

    // QThread::msleep(10000);
    // เรียก OID ที่ระบุ:
    // BacklightDisplay->setdir_gpio("out");
    // BacklightDisplay->resetGpio();
    //    sendLineNotify("message1\nmessage2");
    //    QString message = QString("%1\nRADIO 1\n"
    //                              "RADIO TEMP NORMAL\n"
    //                              "Radio Temperature: %2°C"
    //                              )
    //            .arg("radioName").arg(37.5, 0, 'f', 2);
    //    sendLineNotify(message);
}

MainWindow::~MainWindow() {
    //    delete server;
}

void MainWindow::initTransmitteVal(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid){
    bool found = false;

    Q_FOREACH(transmitter *tx, view_transmitter_list)
    {
        if (!tx)
            continue;

        if (txIndex == tx->txIndex)
        {
            found = true;

            // อัปเดตค่าที่มาจาก database / config
            tx->maxFwdPowerWatt   = maxFwdPowerWatt;
            tx->alertPowerWatt    = alertFwdPowerWatt;
            tx->warningPowerWatt  = warningFwdPowerWatt;
            tx->alertRssi         = alertRssi;
            tx->warningRssi       = warningRssi;
            tx->interval          = interval;
            tx->alertVSWR         = alertVSWR;
            tx->warningVSWR       = warningVSWR;
            tx->stationName       = stationName;
            tx->frequency         = frequency;
            tx->ipAddress         = ipAddress;
            tx->receive_enable    = receive_enable;
            tx->receive_ipaddress = receive_ipaddress;
            tx->oid               = oid;

            // ถ้าต้องการ realtime info ก็ส่งได้
            sendAllTransmitterInfoToQml(tx->txIndex);
            QJsonObject param;
            param.insert("menuID", "getWarnParm");
            param.insert("name", tx->stationName);
            param.insert("freq", tx->frequency);
            param.insert("txIndex", tx->txIndex);
            const QString message =
                QString::fromUtf8(QJsonDocument(param).toJson(QJsonDocument::Compact));

            emit cppCommand(message);

            // อัปเดต QML model / form
            sendAllTransmitterToQml(tx->txIndex);

            // emit updateTransmitterSignal(tx->txIndex,
            //                              tx->maxFwdPowerWatt,
            //                              tx->alertPowerWatt,
            //                              tx->warningPowerWatt,
            //                              tx->alertRssi,
            //                              tx->warningRssi,
            //                              tx->interval,
            //                              tx->alertVSWR,
            //                              tx->warningVSWR,
            //                              tx->stationName,
            //                              tx->frequency,
            //                              tx->ipAddress,
            //                              tx->receive_enable,
            //                              tx->receive_ipaddress,
            //                              tx->oid);
            break;
        }
    }

    if (!found) {
        qWarning() << "initTransmitteVal: txIndex not found =" << txIndex;
    }
}

bool MainWindow::sendToWiFiManager(const QString &message)
{
#ifndef IVIEW_HAS_WIFI
    qWarning() << "WiFi command ignored because this build has WiFi disabled:" << message;
    return false;
#endif

    if (chatServer == nullptr || chatServer->WiFiManagerSocketClients == Q_NULLPTR) {
        qWarning() << "WiFiManager socket is null, cannot send:" << message;
        return false;
    }

    if (chatServer->WiFiManagerSocketClients->state() != QAbstractSocket::ConnectedState) {
        qWarning() << "WiFiManager socket is not connected, cannot send:" << message;
        return false;
    }

    chatServer->WiFiManagerSocketClients->sendTextMessage(message);
    return true;
}

bool MainWindow::sendToHotspotManager(const QString &message)
{
#ifndef IVIEW_HAS_WIFI
    qWarning() << "Hotspot command ignored because this build has WiFi disabled:" << message;
    return false;
#endif

    if (chatServer == nullptr || chatServer->HotspotManagerSocketClients == Q_NULLPTR) {
        qWarning() << "HotspotManager socket is null, cannot send:" << message;
        return false;
    }

    if (chatServer->HotspotManagerSocketClients->state() != QAbstractSocket::ConnectedState) {
        qWarning() << "HotspotManager socket is not connected, cannot send:" << message;
        return false;
    }

    chatServer->HotspotManagerSocketClients->sendTextMessage(message);
    return true;
}

void MainWindow::emitClearWifiScanToQml()
{
    QJsonObject obj;
    obj.insert("menuID", "clearScan");
    emit cppCommand(QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact)));
}

void MainWindow::connected(QString ip){
    qDebug() << "connected ip:" << ip << " dev.ip size" << dev.ip.size();

    if(dev.ip.size() < 1){
        qDebug() << "dev.ip.append";
        dev.ip.append(ip);
        dev.connect++;
        Q_FOREACH(role *r, role_list)
        {
            if(r->currentActive == true){
                dev.all_device = 0;
                qDebug() << "r->tx_list.size();" << r->tx_list.size();
                for(int i=0; i < r->tx_list.size(); i++){
                    if(r->tx_list.at(i) != 0){
                        dev.all_device++;
                    }
                }
            }
        }
        dev.disconnect = dev.all_device - dev.connect;
        QJsonDocument jsonDoc;
        QJsonObject Param;
        Param.insert("menuID", "view_update_Page");
        Param.insert("all_device", dev.all_device);
        Param.insert("connect", dev.connect);
        Param.insert("disconnect", dev.disconnect);
        qDebug() << "currentRoleSelected:" << currentRoleSelected << " role_list.at(currentRoleSelected)->name" << getRoleNameById(currentRoleSelected);
        Param.insert("roleName", getRoleNameById(currentRoleSelected));
        jsonDoc.setObject(Param);
        QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        qDebug() << "view_update_Page: dev.all_devicev=" << dev.all_device << " dev.connect=" << dev.connect << " dev.disconnect=" << dev.disconnect;
        chatServer->broadcastMessage(message);
    }
    else{
        Q_FOREACH(QString s, dev.ip)
        {
            if(s != ip){
                qDebug() << "connected s:" << s << " ip" << ip;
                dev.ip.append(ip);
                dev.connect++;
                Q_FOREACH(role *r, role_list)
                {
                    if(r->currentActive == true){
                        dev.all_device = 0;
                        qDebug() << "r->tx_list.size();" << r->tx_list.size();
                        for(int i=0; i < r->tx_list.size(); i++){
                            if(r->tx_list.at(i) != 0){
                                dev.all_device++;
                            }
                        }
                    }
                }
                dev.disconnect = dev.all_device - dev.connect;
                QJsonDocument jsonDoc;
                QJsonObject Param;
                Param.insert("menuID", "view_update_Page");
                Param.insert("all_device", dev.all_device);
                Param.insert("connect", dev.connect);
                Param.insert("disconnect", dev.disconnect);
                qDebug() << "currentRoleSelected:" << currentRoleSelected << " role_list.at(currentRoleSelected)->name" << getRoleNameById(currentRoleSelected);
                Param.insert("roleName", getRoleNameById(currentRoleSelected));
                jsonDoc.setObject(Param);
                QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                qDebug() << "view_update_Page: dev.all_devicev=" << dev.all_device << " dev.connect=" << dev.connect << " dev.disconnect=" << dev.disconnect;
                chatServer->broadcastMessage(message);
            }
        }
    }
}

void MainWindow::connectedServer(QWebSocket *newClient){
    qDebug() << "connectedServer:" << newClient;
    QJsonDocument jsonDoc;
    QJsonObject Param;
    Param.insert("menuID", "view_update_Page");
    Param.insert("all_device", dev.all_device);
    Param.insert("connect", dev.connect);
    Param.insert("disconnect", dev.disconnect);
    qDebug() << "currentRoleSelected:" << currentRoleSelected << " role_list.at(currentRoleSelected)->name" << getRoleNameById(currentRoleSelected);
    Param.insert("roleName", getRoleNameById(currentRoleSelected));
    jsonDoc.setObject(Param);
    QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    qDebug() << "view_update_Page:" << message;
    newClient->sendTextMessage(message);
}


void MainWindow::onSnmpEntryFound(const QString &oid, const QString &value)
{
    qDebug() << "SNMP OID:" << oid << "Value:" << value;
}

void MainWindow::onSnmpFinished()
{
    qDebug() << "SNMP GET/WALK completed";
}

void MainWindow::onSnmpError(const QString &error)
{
    qWarning() << "SNMP Error:" << error;
}

void MainWindow::appendOidList(QList<OidCommand> data){
    oidList = data;
}

// mainwindow.cpp
void MainWindow::deleteOidCommand(OidCommand data, int id)
{
    for (auto it = oidList.begin(); it != oidList.end(); ++it) {
        if (it->id == id) {
            QJsonObject Param;
            Param.insert("menuID",       "listOidCommand");
            Param.insert("id",           it->id);
            Param.insert("name",         it->name);
            Param.insert("hasRxRadio",   it->hasRxRadio);
            Param.insert("ip",           it->ip);
            Param.insert("oidFrequency", it->oidFrequency);
            Param.insert("oidRssi",      it->oidRssi);
            Param.insert("oidStatus",    it->oidStatus);
            Param.insert("oidSqlLevel",  it->oidSqlLevel);
            Param.insert("snmpCommunity", it->snmpCommunity);
            Param.insert("snmpPort",      it->snmpPort);
            Param.insert("pollInterval",  it->pollInterval);
            Param.insert("visible",      data.visible);

            QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact);
            qDebug() << "deleteOidCommand::" << message;
            emit cppCommand(message);
            chatServer->broadcastMessage(message);

            if (!data.visible) {
                it = oidList.erase(it);
            }
            break;
        }
    }
}

// mainwindow.cpp
void MainWindow::updateDataSlot(OidCommand data, int id)
{
    for (OidCommand &item : oidList) {
        if (item.id == id) {
            item.name          = data.name;
            item.hasRxRadio    = data.hasRxRadio;
            item.ip            = data.ip;
            item.oidFrequency  = data.oidFrequency;
            item.oidRssi       = data.oidRssi;
            item.oidStatus     = data.oidStatus;
            item.oidSqlLevel   = data.oidSqlLevel;
            item.snmpCommunity = data.snmpCommunity;
            item.snmpPort      = data.snmpPort;
            item.pollInterval  = data.pollInterval;

            qDebug() << "item" << item.name << item.ip << item.oidFrequency
                     << item.oidRssi << item.oidStatus << item.oidSqlLevel
                     << item.snmpCommunity << item.snmpPort << item.pollInterval;
            qDebug() << "data" << data.name << data.ip << data.oidFrequency
                     << data.oidRssi << data.oidStatus << data.oidSqlLevel
                     << data.snmpCommunity << data.snmpPort << data.pollInterval;
            break;
        }
    }
    sendOidListCommand(id);
}

void MainWindow::setTimeHWClockSlot(){
    setSystemFromHwclock();
}

void MainWindow::getIndexTimerSlot(){
    qDebug() << "getIndexTimerSlot:";
    myDatabase->getScreenBlank();
}

void MainWindow::timerProcess()
{
    Q_FOREACH(transmitter *tx, view_transmitter_list)
    {
        if (!tx)
            continue;

        if (!tx->visible)
        {
            tx->insertDataLogger = false;
            tx->insertLineSeries = false;
            continue;
        }

        if (!tx->socketClient)
            continue;

        if (tx->socketClient->isConnected == false)
        {
            // qDebug()<<"timerProcess:" << tx->ipAddress << " tx->socketClient->isConnected" << tx->socketClient->isConnected;
            tx->socketClient->createConnection(tx->txIndex,tx->ipAddress,1234);
            tx->startConnect = QDateTime::currentDateTime();
            tx->change_state(tx->socketClient->isConnected);
            // qDebug()<<"timerProcess:" << tx->ipAddress << " tx->socketClient->isConnected" << tx->socketClient->isConnected;
        }
        else
        {
            if ((QDateTime::currentDateTime().toSecsSinceEpoch() - tx->lastMessage.toSecsSinceEpoch()) >  tx->timeout)
            {
                if(tx->disconnectInsertLocked){
                    continue;
                }
                tx->connectionStatus = false;
                // state_online = false;
                tx->change_state(tx->connectionStatus);
                qDebug() << "change_state last_state:" << tx->last_state
                         << " current_state:" << tx->current_state;
                tx->endLog = QDateTime::currentDateTime();
                tx->startLog = tx->startConnect;
                tx->log_eventDuration = tx->endLog.toSecsSinceEpoch() - tx->startLog.toSecsSinceEpoch() - tx->timeout;
                qDebug() << "timerProcess" << tx->connectionStatus;
                // myDatabase->insertDataLogger(tx->txIndex,tx->fwdPowerWatt,tx->fwdPowerDB,tx->maxFwdPowerWatt,tx->rwdPowerWatt,tx->rwdPowerDB,tx->vswr,tx->connectionStatus,tx->stationName,tx->frequency,tx->log_eventDuration,tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                tx->socketClient->m_webSocket.close();

                tx->log_vswr = 1;
                tx->log_rwdPowerDB = -95;
                tx->log_fwdPowerDB = -95;
                tx->log_fwdPowerWatt = 0;
                tx->log_rwdPowerWatt = 0;
                tx->insertDataLogger = true;
                tx->disconnectInsertLocked = true;
                qWarning() << "1 timerProcess tx->insertDataLogger -->" << tx->insertDataLogger;
                tx->log_dateStart = tx->endLog.toString("yyyy-MM-dd");
                tx->log_timeStart = tx->endLog.toString("hh-mm-ss");
                sendAllTransmitterInfoToQml(tx->txIndex);
                tx->startLog = QDateTime::currentDateTime();

            }
        }
        if (tx->connectionStatus != tx->socketClient->isConnected)
        {
            if (tx->connectionStatus == false)
            {
                tx->connectionStatus = tx->socketClient->isConnected;
                tx->log_vswr = 1;
                tx->log_rwdPowerDB = -95;
                tx->log_fwdPowerDB = -95;
                tx->log_fwdPowerWatt = 0;
                tx->log_rwdPowerWatt = 0;
                tx->change_state(tx->socketClient->isConnected);
                tx->insertDataLogger = true;
                qWarning() << "2 timerProcess tx->insertDataLogger -->" << tx->insertDataLogger;
                tx->endLog = QDateTime::currentDateTime();
                tx->log_eventDuration = tx->endLog.toSecsSinceEpoch() - tx->startLog.toSecsSinceEpoch();
                tx->log_dateStart = tx->endLog.toString("yyyy-MM-dd");
                tx->log_timeStart = tx->endLog.toString("hh-mm-ss");
                sendAllTransmitterInfoToQml(tx->txIndex);
            }
        }
        // tx->change_state(tx->socketClient->isConnected);
    }
}

void MainWindow::broadcastCurrentDateTime()
{

    QString currentTime = QTime::currentTime().toString("hh:mm:ss");
    QString currentDate = QDate::currentDate().toString("ddd yyyy-MM-dd");
    QString message = QString("{\"menuID\":\"broadcastLocalTime\", \"currentTime\":\"%1\", \"currentDate\":\"%2\"}")
                          .arg(currentTime).arg(currentDate);
    //    emit cppCommand(message);
    chatServer->broadcastMessage(message);
}
void MainWindow::updateNetworkInfo(qint8 dhcpmethod, QString ipaddress, QString subnet, QString gateway, QString pridns, QString secdns, QString ntpServer, QString macAddress, QString phyNetworkName)
{
    QString message = QString("{\"menuID\":\"network\", \"dhcpmethod\":%1, \"ipaddress\":\"%2\", \"subnet\":\"%3\", \"gateway\":\"%4\", \"pridns\":\"%5\", \"secdns\":\"%6\", \"ntpServer\":\"%7\", \"macAddress\":\"%8\", \"phyNetworkName\":\"%9\"}")
    .arg(dhcpmethod).arg(ipaddress).arg(subnet).arg(gateway).arg(pridns).arg(secdns).arg(ntpServer).arg(macAddress).arg(phyNetworkName);
    qDebug() << "updateNetworkInfo:" << message;
    emit cppCommand(message);
}

void MainWindow::sendAllTransmitterToQml(int id)
{
    QString message;
    int webIndex = 1;
    Q_FOREACH(transmitter *tx, all_transmitter_list)
    {
        tx->webIndex = webIndex;
        webIndex++;
        if ((id == 0) || (id == tx->txIndex))
        {
            message = QString("{"
                              "\"menuID\"               :\"listTransmitter\", "
                              "\"index\"                :%1, "
                              "\"stationName\"          :\"%2\", "
                              "\"alertFwdPowerWatt\"      :%3, "
                              "\"warningFwdPowerWatt\"      :%4, "
                              "\"alertRssi\"      :%5, "
                              "\"warningRssi\"      :%6, "
                              "\"alertVSWR\"      :%7, "
                              "\"warningVSWR\"      :%8, "
                              "\"interval\"      :%9, "
                              "\"frequency\"            :%10, "
                              "\"ipAddress\"            :\"%11\", "
                              "\"visible\"              :%12, "
                              "\"webindex\"             :%13, "
                              "\"receive_enable\"          :%14, "
                              "\"receive_ipaddress\"       :\"%15\", "
                              "\"maxFwdPowerWatt\"      :%16, "
                              "\"oid\"                  :%17 "
                              "}"
                              )
                          .arg(tx->txIndex)
                          .arg(tx->stationName)
                          .arg(tx->alertPowerWatt)
                          .arg(tx->warningPowerWatt)
                          .arg(tx->alertRssi)
                          .arg(tx->warningRssi)
                          .arg(tx->alertVSWR)
                          .arg(tx->warningVSWR)
                          .arg(tx->interval)
                          .arg(tx->frequency)
                          .arg(tx->ipAddress)
                          .arg(tx->visible)
                          .arg(tx->webIndex)
                          .arg(tx->receive_enable)
                          .arg(tx->receive_ipaddress)
                          .arg(tx->maxFwdPowerWatt)
                          .arg(tx->oid)
                ;
            // qDebug() << "sendAllTransmitterToQml:" << message
            //          << "all_transmitter_list.size()" << all_transmitter_list.size();
            emit cppCommand(message);
            chatServer->broadcastMessage(message);
        }
        if((id != 0) & (id == tx->txIndex)) break;
    }
}

void MainWindow::setLocation(QString location)
{
    location = location.trimmed();

    if (location.isEmpty() || location.contains("Select"))
        return;

    QString command = QString("ln -sfn /usr/share/zoneinfo/%1 /etc/localtime").arg(location);
    int ret = system(command.toStdString().c_str());

    qDebug() << "setLocation command:" << command << "ret:" << ret;

    timeLocation = location;

    emit updateSystemSettingsSignal(1, ntp, ntpServer, timeLocation);
    writeXMLConfigFile();

    QJsonObject Param;
    Param.insert("menuID", "setLocation");
    Param.insert("location", timeLocation);

    QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact);
    qDebug() << "setLocation(QString location) <<" << location << "message" << message;

    emit cppCommand(message);
}

void MainWindow::getTimezone()
{
    QString prog = "/bin/bash";//shell
    QStringList arguments;
    QString Timezone;
    QProcess getTimezoneQProcess;
    arguments << "-c" << QString("ls -la /etc/localtime | grep '/usr/share/zoneinfo/' | awk '{print $11}'");
    getTimezoneQProcess.start(prog , arguments);
    getTimezoneQProcess.waitForFinished(100);
    Timezone = QString(getTimezoneQProcess.readAll()).trimmed();
    arguments.clear();
    qDebug() << "Timezone" << Timezone;
    timeLocation = Timezone.replace("/usr/share/zoneinfo/","");
}

void MainWindow::updateNTPServer(QString value)
{
    ntpServer=value;
    ntp = true;
    system("timedatectl set-ntp 1");
    systemAndNetwork->setNTPServer(ntpServer);
    systemAndNetwork->resetNtp();
    emit updateSystemSettingsSignal(1,ntp,ntpServer,timeLocation);
    writeXMLConfigFile();
    QJsonDocument jsonDoc;
    QJsonObject Param;
    Param.insert("menuID", "updateNTPServer");
    Param.insert("ntpServer", ntpServer);
    jsonDoc.setObject(Param);
    QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    qDebug() << "updateNTPServer(QString value) <<" << value << " message" << message;
    emit cppCommand(message);
}

void MainWindow::setcurrentDatetime(QString dateTime){
    QString date;
    QString time;

    if (dateTime.split(" ").size() >= 2){
        date = QString(dateTime.split(" ").at(0)).replace("/","-");
        time = QString(dateTime.split(" ").at(1))+":00";
        system("timedatectl set-ntp 0");
        QString command = QString("date --set '%1 %2'").arg(date).arg(time);
        system(command.toStdString().c_str());
    }

    ntp = false;
    emit updateSystemSettingsSignal(1,ntp,ntpServer,timeLocation);
    // writeXMLConfigFile();
}

void MainWindow::getMonitorPage(QWebSocket *webSender)
{
    qDebug() << "role_list" << role_list.size();
    Q_FOREACH(role *_role, role_list)
    {
        qDebug() << "currentRoleSelected:" << currentRoleSelected << " _role->id" << _role->id;
        if (currentRoleSelected == _role->id){
            QString message = QString("{"
                                      "\"menuID\"               :\"listRole\", "
                                      "\"index\"                :%1, "
                                      "\"name\"                 :\"%2\", "
                                      "\"chId1\"                :%3, "
                                      "\"chId2\"                :%4, "
                                      "\"chId3\"                :%5, "
                                      "\"chId4\"                :%6, "
                                      "\"chId5\"                :%7, "
                                      "\"chId6\"                :%8, "
                                      "\"chId7\"                :%9, "
                                      "\"chId8\"                :%10, "
                                      "\"chId9\"                :%11, "
                                      "\"chId10\"               :%12, "
                                      "\"chId11\"               :%13, "
                                      "\"chId12\"               :%14, "
                                      "\"chId13\"               :%15, "
                                      "\"chId14\"               :%16, "
                                      "\"chId15\"               :%17, "
                                      "\"chId16\"               :%18, "
                                      "\"visible\"              :%19,  "
                                      "\"rs232Id1\"             :%20, "
                                      "\"rs232Id2\"             :%21, "
                                      "\"currentRoleSelected\"             :%22 "
                                      "}"
                                      )
                                  .arg(_role->id)
                                  .arg(_role->name)
                                  .arg(_role->tx_list.at(0))
                                  .arg(_role->tx_list.at(1))
                                  .arg(_role->tx_list.at(2))
                                  .arg(_role->tx_list.at(3))
                                  .arg(_role->tx_list.at(4))
                                  .arg(_role->tx_list.at(5))
                                  .arg(_role->tx_list.at(6))
                                  .arg(_role->tx_list.at(7))
                                  .arg(_role->tx_list.at(8))
                                  .arg(_role->tx_list.at(9))
                                  .arg(_role->tx_list.at(10))
                                  .arg(_role->tx_list.at(11))
                                  .arg(_role->tx_list.at(12))
                                  .arg(_role->tx_list.at(13))
                                  .arg(_role->tx_list.at(14))
                                  .arg(_role->tx_list.at(15))
                                  .arg(_role->visible)
                                  .arg(_role->rs232Id1)
                                  .arg(_role->rs232Id2)
                                  .arg(currentRoleSelected)
                ;
            qDebug() << "message listRole" << message;
            webSender->sendTextMessage(message);
            break;
        }
    }

    role updateRole;
    updateRole.id = currentRoleSelected;
    if (updateRole.id == currentRoleSelected)
    {
        view_transmitter_list.clear();
        if (tx_list.size() > 0)
        {
            Q_FOREACH(int txId, tx_list)
            {
                Q_FOREACH(transmitter *tx, all_transmitter_list)
                {
                    if ((txId != 0) & (txId == tx->txIndex))
                    {
                        view_transmitter_list.append(tx);
                    }
                }
            }

        }
    }
    sendAllRoleToQml(currentRoleSelected);
    sendAllTransmitterInfoToQml(0);
}

void MainWindow::getNetworkPage(QWebSocket *webSender)
{
    quint8 dhcpmethodInt;
    if (eth0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
    QString message = QString("{\"menuID\":\"network\", \"dhcpmethod\":%1, \"ipaddress\":\"%2\", \"subnet\":\"%3\", \"gateway\":\"%4\", \"pridns\":\"%5\", \"secdns\":\"%6\", \"macAddress\":\"%7\", \"phyNetworkName\":\"%8\", \"ntpServer\":\"%9\"}")
                          .arg(dhcpmethodInt).arg(eth0.ipaddress).arg(eth0.subnet).arg(eth0.gateway).arg(eth0.pridns).arg(eth0.secdns).arg(eth0.macAddress).arg("eth0").arg(ntpServer);
    webSender->sendTextMessage(message);

    if (hasWifiFeature()) {
        dhcpmethodInt = 0;
        message = "";
        if (wlan0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        message = QString("{\"menuID\":\"network\", \"dhcpmethod\":%1, \"ipaddress\":\"%2\", \"subnet\":\"%3\", \"gateway\":\"%4\", \"pridns\":\"%5\", \"secdns\":\"%6\", \"macAddress\":\"%7\", \"phyNetworkName\":\"%8\", \"ntpServer\":\"%9\"}")
                      .arg(dhcpmethodInt).arg(wlan0.ipaddress).arg(wlan0.subnet).arg(wlan0.gateway).arg(wlan0.pridns).arg(wlan0.secdns).arg(wlan0.macAddress).arg("wlan0").arg(ntpServer);
        webSender->sendTextMessage(message);

        dhcpmethodInt = 0;
        message = "";
        if (Hotspot.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        message = QString("{\"menuID\":\"network\", \"dhcpmethod\":%1, \"ipaddress\":\"%2\", \"subnet\":\"%3\", \"gateway\":\"%4\", \"pridns\":\"%5\", \"secdns\":\"%6\", \"macAddress\":\"%7\", \"phyNetworkName\":\"%8\", \"ntpServer\":\"%9\", \"ssid\":\"%10\", \"pwd\":\"%11\"}")
                      .arg(dhcpmethodInt).arg(Hotspot.ipaddress).arg(Hotspot.subnet).arg(Hotspot.gateway).arg(Hotspot.pridns).arg(Hotspot.secdns).arg(Hotspot.macAddress).arg("Hotspot").arg(ntpServer).arg(ssidNameHotspot).arg(pwdHotspot);
        qDebug() << "Hotspot message" << message;
        webSender->sendTextMessage(message);
    }
}
void MainWindow::getThruLan(QWebSocket *webSender)
{
    sendAllTransmitterToQml(0);
}

void MainWindow::getOid(QWebSocket *webSender)
{
    sendOidListCommand(0);
}

void MainWindow::getRole(QWebSocket *webSender)
{
    sendAllRoleToQml(0);
}

void MainWindow::getSystemPage(QWebSocket *webSender)
{
    //    system("rm /var/www/html/database/cwpbackup.bin");
    int dateTimeMethod;
    if (ntp){
        dateTimeMethod = 1;
    }else{
        dateTimeMethod = 2;
    }

    QString message = QString("{\"menuID\":\"system\", \"SwVersion\":\"%1\", \"HwVersion\":\"%2\", \"dateTimeMethod\":\"%3\", \"ntpServer\":\"%4\", \"location\":\"%5\"}")
                          .arg(SwVersion).arg(HwVersion).arg(dateTimeMethod).arg(ntpServer).arg(timeLocation);
    webSender->sendTextMessage(message);
}

void MainWindow::socketClientClosed(int txIndex, QString ipaddress)
{
    Q_FOREACH(transmitter *tx, all_transmitter_list)
    {
        if (txIndex == tx->txIndex)
        {
            if (tx->connectionStatus)
            {
                tx->connectionStatus = false;
                tx->endLog = QDateTime::currentDateTime();
                tx->startLog = tx->startConnect;
                tx->log_eventDuration = tx->endLog.toSecsSinceEpoch() - tx->startLog.toSecsSinceEpoch();
                tx->log_vswr = 1;
                tx->log_rwdPowerDB = -95;
                tx->log_fwdPowerDB = -95;
                tx->log_fwdPowerWatt = 0;
                tx->log_rwdPowerWatt = 0;
                // tx->change_state(tx->socketClient->isConnected);
                tx->insertDataLogger = true;
                qWarning() << "socketClientClosed tx->insertDataLogger -->" << tx->insertDataLogger;
                tx->log_dateStart = tx->endLog.toString("yyyy-MM-dd");
                tx->log_timeStart = tx->endLog.toString("hh-mm-ss");
                //                myDatabase->insertDataLogger(tx->txIndex,tx->fwdPowerWatt,tx->fwdPowerDB,tx->maxFwdPowerWatt,tx->rwdPowerWatt,tx->rwdPowerDB,tx->vswr,tx->connectionStatus,tx->stationName,tx->frequency,tx->log_eventDuration,tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                sendAllTransmitterInfoToQml(tx->txIndex);
                tx->socketClient->m_webSocket.close();
                tx->startLog = QDateTime::currentDateTime();
            }
            break;
        }
    }
    Q_FOREACH(QString s, dev.ip)
    {
        if(s == ipaddress){
            dev.ip.removeOne(ipaddress);
            dev.connect--;
            Q_FOREACH(role *r, role_list)
            {
                if(r->currentActive == true){
                    dev.all_device = 0;
                    qDebug() << "r->tx_list.size();" << r->tx_list.size();
                    for(int i=0; i < r->tx_list.size(); i++){
                        if(r->tx_list.at(i) != 0){
                            dev.all_device++;
                        }
                    }
                }
            }
            dev.disconnect = dev.all_device - dev.connect;
            QJsonDocument jsonDoc;
            QJsonObject Param;
            Param.insert("menuID", "view_update_Page");
            Param.insert("all_device", dev.all_device);
            Param.insert("connect", dev.connect);
            Param.insert("disconnect", dev.disconnect);
            qDebug() << "currentRoleSelected:" << currentRoleSelected << " role_list.at(currentRoleSelected)->name" << getRoleNameById(currentRoleSelected);
            Param.insert("roleName", getRoleNameById(currentRoleSelected));
            jsonDoc.setObject(Param);
            QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
            qDebug() << "view_update_Page:" << message;
            chatServer->broadcastMessage(message);
        }
    }
}

void MainWindow::TextMessageReceived(QString message,int txIndex, QString ipaddress)
{
    if (message.contains("nan")) message.replace("nan","0");

    QJsonDocument d = QJsonDocument::fromJson(message.toUtf8());
    QJsonObject command = d.object();
    QString getCommand =  QJsonValue(command["menuID"]).toString();

    // qDebug() << "TextMessageReceived getCommand" << QJsonValue(command["timeList"]).toString();
    if (getCommand == "view_transmitter_list")
    {
        // qWarning() << "appliedFrequencyHz << " << command["appliedFrequencyHz"].toInt()
        // << " stationName << " << command["stationName"].toString()
        // << " txIndex << " << txIndex;

        // qWarning() << "view_transmitter_list --> " << command;

        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (txIndex == tx->txIndex)
            {
                // เก็บค่าเดิมไว้ก่อน
                QString oldStationName = tx->stationName;
                int oldFrequency = tx->frequency;
                // int oldOid = tx->receive_enable;

                // อ่านค่าใหม่จาก command
                QString newStationName = QJsonValue(command["stationName"]).toString();
                int newFrequency = QJsonValue(command["appliedFrequencyHz"]).toInt();
                // int newOid = QJsonValue(command["has_snmprssi"]).toInt();

                tx->fwdPowerWatt = QJsonValue(command["fwdPowerWatt"]).toDouble();
                tx->fwdPowerDB = QJsonValue(command["fwdPowerDB"]).toDouble();
                tx->rwdPowerWatt = QJsonValue(command["rwdPowerWatt"]).toDouble();
                tx->rwdPowerDB = QJsonValue(command["rwdPowerDB"]).toDouble();
                tx->vswr = QJsonValue(command["vswr"]).toDouble();
                tx->rssiReceive = QJsonValue(command["rssi"]).toDouble();

                tx->insertDataLogger = QJsonValue(command["insertDataLogger"]).toBool();
                tx->log_fwdPowerWatt = QJsonValue(command["fwdPowerWattList"]).toDouble();
                tx->log_fwdPowerDB = QJsonValue(command["fwd_dBmList"]).toDouble();
                tx->log_rwdPowerWatt = QJsonValue(command["rwdPowerWattList"]).toDouble();
                tx->log_rwdPowerDB = QJsonValue(command["rwd_dBmList"]).toDouble();
                tx->log_vswr = QJsonValue(command["vswrList"]).toDouble();
                tx->log_eventDuration = QJsonValue(command["durationList"]).toInt();
                tx->log_dateStart = QJsonValue(command["dateList"]).toString();
                tx->log_timeStart = QJsonValue(command["timeList"]).toString();

                tx->fwdVoltage = QJsonValue(command["fwdVoltage"]).toDouble();
                tx->rwdVoltage = QJsonValue(command["rwdVoltage"]).toDouble();
                tx->calLowVoltage = QJsonValue(command["calLowVoltage"]).toDouble();
                tx->calHighVoltage = QJsonValue(command["calHighVoltage"]).toDouble();
                tx->calLowPower = QJsonValue(command["calLowPower"]).toDouble();
                tx->calHighPower = QJsonValue(command["calHighPower"]).toDouble();
                tx->calRwdOffset = QJsonValue(command["calRwdOffset"]).toDouble();
                tx->insertLineSeries = 1;

                // อัปเดตค่าจริง
                tx->stationName = newStationName;
                tx->frequency = newFrequency;
                // tx->receive_enable = newOid;

                qDebug() << "newStationName << " << newStationName
                         << " oldStationName << " << oldStationName
                         << " newFrequency << " << newFrequency
                         << " oldFrequency << " << oldFrequency << " updateToQmlVariable << " << updateToQmlVariable
                         << " newOid << " << newOid
                         << " oldOid << " << oldOid;

                // อันนี้ยังส่งได้ตามเดิม ถ้าต้องการให้ข้อมูล realtime อื่นอัปเดต
                sendAllTransmitterInfoToQml(tx->txIndex);

                // เช็คว่ามีการเปลี่ยนเฉพาะ 2 ค่านี้หรือไม่
                bool stationOrFrequencyChanged =
                    (oldStationName != newStationName) ||
                    (oldFrequency != newFrequency) ||
                    (oldOid != newOid);

                if (stationOrFrequencyChanged || (updateToQmlVariable == true))
                {
                    qDebug() << "rxSnmpConfig receive_enable << " << tx->receive_enable
                             << " tx->receive_ipaddress << " << tx->receive_ipaddress;
                    qDebug() << "stationOrFrequencyChanged newStationName << " << newStationName
                             << " oldStationName << " << oldStationName
                             << " newFrequency << " << newFrequency
                             << " oldFrequency << " << oldFrequency;

                    QJsonDocument jsonDoc;
                    QJsonObject Param;
                    Param.insert("menuID", "getWarnParm");
                    Param.insert("name", tx->stationName);
                    Param.insert("freq", tx->frequency);
                    Param.insert("receive_enable", tx->receive_enable);
                    Param.insert("receive_ipaddress", tx->receive_ipaddress);
                    Param.insert("txIndex", txIndex);
                    jsonDoc.setObject(Param);
                    QString messages = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                    emit cppCommand(messages);
                    sendAllTransmitterToQml(tx->txIndex);

                    emit updateTransmitterSignal(tx->txIndex,
                                                 tx->maxFwdPowerWatt,
                                                 tx->alertPowerWatt,
                                                 tx->warningPowerWatt,
                                                 tx->alertRssi,
                                                 tx->warningRssi,
                                                 tx->interval,
                                                 tx->alertVSWR,
                                                 tx->warningVSWR,
                                                 tx->stationName,
                                                 tx->frequency,
                                                 tx->ipAddress,
                                                 tx->receive_enable,
                                                 tx->receive_ipaddress,
                                                 tx->oid);
                    updateToQmlVariable = false;
                }

                break;
            }
        }
    }
    else {
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (txIndex == tx->txIndex)
            {
                tx->lastMessage = QDateTime::currentDateTime();
                break;
            }
        }
    }
    if(getCommand == "alarmEvent"){
        qDebug() << "TextMessageReceived alarmEvent"
                 << message << " txIndex::" << txIndex;
        emit cppCommand(message);
    }
    else if(getCommand == "getWarnParm"){
        qDebug() << "getWarnParm::"
                 << message << " txIndex::" << txIndex;

        int txIndexs = txIndex-1;
        int devicePower = QJsonValue(command["devicePower"]).toInt();
        int lowPowerAlert = QJsonValue(command["lowPowerAlert"]).toInt();
        int lowPowerWarning = QJsonValue(command["lowPowerWarning"]).toInt();
        double vswrAlert = QJsonValue(command["vswrAlert"]).toDouble();
        double vswrWarning = QJsonValue(command["vswrWarning"]).toDouble();

        QJsonDocument jsonDoc;
        QJsonObject Param;
        Param.insert("menuID", "getWarnParm");
        Param.insert("devicePower", devicePower);
        Param.insert("lowPowerAlert", lowPowerAlert);
        Param.insert("lowPowerWarning", lowPowerWarning);
        Param.insert("vswrAlert", vswrAlert);
        Param.insert("vswrWarning", vswrWarning);
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (txIndex == tx->txIndex)
            {
                Param.insert("name", tx->stationName);
                Param.insert("freq", tx->frequency);
                Param.insert("receive_enable", tx->receive_enable);
                Param.insert("receive_ipaddress", tx->receive_ipaddress);
                emit updateTransmitterSignal(tx->txIndex,devicePower,lowPowerAlert,lowPowerWarning,tx->alertRssi,tx->warningRssi,tx->interval,vswrAlert,vswrWarning,tx->stationName,tx->frequency,tx->ipAddress,tx->receive_enable,tx->receive_ipaddress,tx->oid);
                break;
            }
        }
        Param.insert("txIndex", txIndex);
        jsonDoc.setObject(Param);
        QString messages = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        emit cppCommand(messages);
    }
    else if(getCommand == "rxSnmpConfig"){
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (txIndex == tx->txIndex)
            {
                tx->receive_ipaddress = QJsonValue(command["ip"]).toString();
                tx->receive_enable =  QJsonValue(command["hasRxRadio"]).toBool() ? 1 : 0;
                updateToQmlVariable = true;
                qDebug() << "rxSnmpConfig receive_enable << " << tx->receive_enable
                         << " tx->receive_ipaddress << " << tx->receive_ipaddress;
                sendAllTransmitterInfoToQml(tx->txIndex);
                break;
            }
        }
    }
    else if(getCommand == "radioWsConfig"){
        qDebug() << "radioWsConfig" << (command["enabled"]).toBool() << (command["enabled"]).toInt();
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (txIndex == tx->txIndex)
            {
                tx->receive_ipaddress = QJsonValue(command["ip"]).toString();
                updateToQmlVariable = true;
                qDebug() << "rxSnmpConfig receive_enable << " << tx->receive_enable
                         << " tx->receive_ipaddress << " << tx->receive_ipaddress;
                sendAllTransmitterInfoToQml(tx->txIndex);
                break;
            }
        }
    }
    else{
        qDebug() << "Receive Form Powersensor TextMessageReceived << " << message << ipaddress << "\n";
    }
}
void MainWindow::sendLineNotify(QString message)
{
    QString command = QString("lineNotify.py '%1' '%2'").arg(lineToken).arg(message);
    system(command.toStdString().c_str());
}

void MainWindow::sendAllTransmitterInfoToQml(int id)
{
    QString message;
    int count=0;
    int databaseID = 0;
    Q_FOREACH(transmitter *tx, view_transmitter_list)
    {
        if (!tx)
            continue;

        if (!tx->visible)
        {
            tx->insertDataLogger = false;
            tx->insertLineSeries = false;
            continue;
        }
        databaseID++;
        tx->databaseId = databaseID;
        if ((id == 0) || (id == tx->txIndex))
        {
            // qDebug() << "(id == 0) || (id == tx->txIndex)";
            QString duration = QString("%1:%2").arg(tx->log_eventDuration/60, 2, 10, QLatin1Char('0')).arg(tx->log_eventDuration%60, 2, 10, QLatin1Char('0'));
            QString startlog = QString("%1 %2").arg(tx->log_dateStart).arg(tx->log_timeStart);
            startlog.replace(QRegExp("(\\d{2})-(\\d{2})-(\\d{2})$"), "\\1:\\2:\\3");

            QDateTime dt = QDateTime::fromString(startlog, "yyyy-MM-dd HH:mm:ss");
            if (dt.isValid()) {
                // dt = dt.addMSecs(607);
                // qDebug() << dt.toString("yyyy-MM-dd HH:mm:ss");
            } else {
                qDebug() << "Invalid datetime!";
            }
            // myDatabase->getTotal(tx->txIndex);
            // if(myDatabase->totalCountMax == 0){
            //     tx->log_eventDuration = 0;
            //     qDebug() << "tx->log_eventDuration:" << tx->log_eventDuration;
            // }
            // bool PTT = false;
            // if(tx->connectionStatus == true){
            //     PTT = true;
            // }
            // tx->change_state(tx->socketClient->isConnected);
            QString timeStr = QDateTime::currentDateTime().toString("HH:mm:ss");

            if(tx->changed){
                message = QString("{\"menuID\"          : \"view_transmitter_list\",    "
                                  "\"radioID\"         : %1,    "
                                  "\"fwdPowerWatt\"     : %2,    "
                                  "\"fwdPowerDB\"       : %3,    "
                                  "\"maxFwdPowerWatt\"  : %4,    "
                                  "\"maxFwdPowerDB\"    : %5,    "
                                  "\"rwdPowerWatt\"     : %6,    "
                                  "\"rwdPowerDB\"       : %7,    "
                                  "\"maxRwdPowerWatt\"  : %8,    "
                                  "\"maxRwdPowerDB\"    : %9,    "
                                  "\"vswr\"             : %10,    "
                                  "\"connectionStatus\" : %11,    "
                                  "\"stationName\"      : \"%12\", "
                                  "\"frequency\"        : %13,    "
                                  "\"databaseId\"       : %14,    "
                                  "\"visible\"          : %15,    "
                                  "\"insertDataLogger\" : %16,  "
                                  "\"fwdWattList\"      : %17,  "
                                  "\"fwd_dBmList\"      : %18,  "
                                  "\"rwdWattList\"      : %19,  "
                                  "\"rwd_dBmList\"      : %20,  "
                                  "\"vswrList\"         : %21,  "
                                  "\"durationList\"     : \"%22\",  "
                                  "\"dateList\"         : \"%23\",  "
                                  "\"timeList\"         : \"%24\",  "
                                  "\"fwdVoltage\"       : %25,  "
                                  "\"rwdVoltage\"       : %26,  "
                                  "\"calLowVoltage\"    : %27,  "
                                  "\"calHighVoltage\"   : %28,  "
                                  "\"calLowPower\"      : %29,  "
                                  "\"calHighPower\"     : %30,  "
                                  "\"calRwdOffset\"     : %31,  "
                                  "\"insertLineSeries\" : %32,  "
                                  "\"insertLineRSSI\" : %33,  "
                                  "\"durationSec\"      : %34,  "
                                  "\"listSize\"      : %35,  "
                                  "\"timestamp\"      : \"%36\",  "
                                  "\"rssi\"      : %37,  "
                                  "\"PTT\"         : %38,  "
                                  "\"ipaddress\"      : \"%39\",  "
                                  "\"webIndex\"   : %40,  "
                                  "\"webindex\"   : %40  "
                                  "}"
                                  )
                              .arg(tx->txIndex)
                              .arg(tx->fwdPowerWatt)
                              .arg(tx->fwdPowerDB)
                              .arg(tx->alertPowerWatt)
                              .arg(tx->maxFwdPowerDB)
                              .arg(tx->rwdPowerWatt)
                              .arg(tx->rwdPowerDB)
                              .arg(tx->maxRwdPowerWatt)
                              .arg(tx->maxRwdPowerDB)
                              .arg(tx->vswr)
                              .arg(tx->connectionStatus)
                              .arg(tx->stationName)
                              .arg(tx->frequency)
                              .arg(tx->databaseId)
                              .arg(tx->visible)
                              .arg(tx->insertDataLogger)
                              .arg(tx->log_fwdPowerWatt)
                              .arg(tx->log_fwdPowerDB)
                              .arg(tx->log_rwdPowerWatt)
                              .arg(tx->log_rwdPowerDB)
                              .arg(tx->log_vswr)
                              .arg(duration)
                              .arg(tx->log_dateStart)
                              .arg(dt.time().toString("HH:mm:ss"))
                              .arg(tx->fwdVoltage)
                              .arg(tx->rwdVoltage)
                              .arg(tx->calLowVoltage)
                              .arg(tx->calHighVoltage)
                              .arg(tx->calLowPower)
                              .arg(tx->calHighPower)
                              .arg(tx->calRwdOffset)
                              .arg(tx->insertLineSeries)
                              .arg(tx->receive_enable)
                              .arg(0)
                              .arg(view_transmitter_list.size())
                              .arg(timeStr)
                              .arg(tx->rssiReceive)
                              .arg(PTT)
                              .arg(tx->ipAddress)
                              .arg(tx->databaseId)
                    ;
            }
            else{
                message = QString("{\"menuID\"          : \"view_transmitter_list\",    "
                                  "\"radioID\"         : %1,    "
                                  "\"fwdPowerWatt\"     : %2,    "
                                  "\"fwdPowerDB\"       : %3,    "
                                  "\"maxFwdPowerWatt\"  : %4,    "
                                  "\"maxFwdPowerDB\"    : %5,    "
                                  "\"rwdPowerWatt\"     : %6,    "
                                  "\"rwdPowerDB\"       : %7,    "
                                  "\"maxRwdPowerWatt\"  : %8,    "
                                  "\"maxRwdPowerDB\"    : %9,    "
                                  "\"vswr\"             : %10,    "
                                  "\"connectionStatus\" : %11,    "
                                  "\"stationName\"      : \"%12\", "
                                  "\"frequency\"        : %13,    "
                                  "\"databaseId\"       : %14,    "
                                  "\"visible\"          : %15,    "
                                  "\"insertDataLogger\" : %16,  "
                                  "\"fwdWattList\"      : %17,  "
                                  "\"fwd_dBmList\"      : %18,  "
                                  "\"rwdWattList\"      : %19,  "
                                  "\"rwd_dBmList\"      : %20,  "
                                  "\"vswrList\"         : %21,  "
                                  "\"durationList\"     : \"%22\",  "
                                  "\"dateList\"         : \"%23\",  "
                                  "\"timeList\"         : \"%24\",  "
                                  "\"fwdVoltage\"       : %25,  "
                                  "\"rwdVoltage\"       : %26,  "
                                  "\"calLowVoltage\"    : %27,  "
                                  "\"calHighVoltage\"   : %28,  "
                                  "\"calLowPower\"      : %29,  "
                                  "\"calHighPower\"     : %30,  "
                                  "\"calRwdOffset\"     : %31,  "
                                  "\"insertLineSeries\" : %32,  "
                                  "\"insertLineRSSI\" : %33,  "
                                  "\"durationSec\"      : %34,  "
                                  "\"listSize\"      : %35,  "
                                  "\"timestamp\"      : \"%36\",  "
                                  "\"rssi\"      : %37,  "
                                  "\"PTT\"         : %38,  "
                                  "\"ipaddress\"      : \"%39\",  "
                                  "\"webIndex\"   : %40,  "
                                  "\"webindex\"   : %40  "
                                  "}"
                                  )
                              .arg(tx->txIndex)
                              .arg(tx->fwdPowerWatt)
                              .arg(tx->fwdPowerDB)
                              .arg(tx->alertPowerWatt)
                              .arg(tx->maxFwdPowerDB)
                              .arg(tx->rwdPowerWatt)
                              .arg(tx->rwdPowerDB)
                              .arg(tx->maxRwdPowerWatt)
                              .arg(tx->maxRwdPowerDB)
                              .arg(tx->vswr)
                              .arg(tx->connectionStatus)
                              .arg(tx->stationName)
                              .arg(tx->frequency)
                              .arg(tx->databaseId)
                              .arg(tx->visible)
                              .arg(tx->insertDataLogger)
                              .arg(tx->log_fwdPowerWatt)
                              .arg(tx->log_fwdPowerDB)
                              .arg(tx->log_rwdPowerWatt)
                              .arg(tx->log_rwdPowerDB)
                              .arg(tx->log_vswr)
                              .arg(duration)
                              .arg(tx->log_dateStart)
                              .arg(dt.time().toString("HH:mm:ss"))
                              .arg(tx->fwdVoltage)
                              .arg(tx->rwdVoltage)
                              .arg(tx->calLowVoltage)
                              .arg(tx->calHighVoltage)
                              .arg(tx->calLowPower)
                              .arg(tx->calHighPower)
                              .arg(tx->calRwdOffset)
                              .arg(tx->insertLineSeries)
                              .arg(tx->receive_enable)
                              .arg(tx->log_eventDuration)
                              .arg(view_transmitter_list.size())
                              .arg(timeStr)
                              .arg(tx->rssiReceive)
                              .arg(PTT)
                              .arg(tx->ipAddress)
                              .arg(tx->databaseId)
                    ;
            }

            qDebug() << "cppCommand view_transmitter_list::" << message;
            // qDebug() << "cppCommand tx->insertDataLogger::" << tx->insertDataLogger;
            // qDebug() << "connectionStatus:" << tx->connectionStatus << " tx->log_eventDuration" << tx->log_eventDuration
            //     << " tx->txIndex" << tx->txIndex;
            emit cppCommand(message);
            chatServer->broadcastMessage(message);
            if (tx->insertDataLogger)
            {
                qDebug() << "count:" << count << " tx->changed" << tx->changed;
                tx->endLog = QDateTime::currentDateTime();
                tx->startLog = dt;
                qDebug() << "sendAllTransmitterInfoToQml" << tx->connectionStatus << " tx->startLog" << tx->startLog << " tx->endLog:" << tx->endLog << " startlog:" << startlog << " dt:" << dt;
                QString currentSite = getRoleNameById(currentRoleSelected);
                if (currentSite == "<unknown>") currentSite.clear();
                myDatabase->insertDataLogger(tx->txIndex,currentSite,tx->log_fwdPowerWatt,tx->log_fwdPowerDB,tx->maxFwdPowerWatt,tx->log_rwdPowerWatt,tx->log_rwdPowerDB,tx->log_vswr,tx->rssiReceive,tx->alertPowerWatt,tx->connectionStatus,tx->stationName,tx->frequency,tx->log_eventDuration,startlog,tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                // qWarning() << "myDatabase->insertDataLogger" << tx->insertDataLogger << " currentSite:" << currentSite;
                if(tx->changed){
                    // qWarning() << "myDatabase->updateDataLogger";
                    myDatabase->updateDataLogger(tx->txIndex,tx->log_eventDuration,tx->connectionStatus,tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                    tx->changed = false;
                }
                // if(tx->connectionStatus == true){
                //     if(state_offline == true){
                //         myDatabase->updateDataLogger(tx->txIndex,tx->log_eventDuration,tx->connectionStatus,tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                //         state_offline = false;
                //     }
                // }
                // else{
                //     if(state_online == true){
                //         myDatabase->updateDataLogger(tx->txIndex,tx->log_eventDuration,tx->connectionStatus,tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                //         state_online = false;
                //         state_offline = true;
                //     }
                //     else{

                //     }

                // }

            }


            if (tx->insertDataLogger) tx->insertDataLogger = false;
            if (tx->insertLineSeries) tx->insertLineSeries = false;
            if ((tx->vswr_failed == false) & (tx->vswr >= tx->vswr_max))
            {
                tx->vswr_failed = true;
                QString message = QString("%1\n"
                                          "VSWR WARNING!\n"
                                          "vswr: %2\n"
                                          "FWD Power: %3\n"
                                          "RWD Power: %4\n"
                                          ""
                                          )
                                      .arg(tx->stationName).arg(tx->vswr, 0, 'f', 3).arg(tx->fwdPowerWatt, 0, 'f', 3).arg(tx->rwdPowerWatt, 0, 'f', 3);
                sendLineNotify(message);
            }
            else if ((tx->vswr_failed == true) & (tx->vswr < tx->vswr_max))
            {
                tx->vswr_failed = false;
                QString message = QString("%1\n"
                                          "vswr: %2\n"
                                          "FWD Power: %3\n"
                                          "RWD Power: %4\n"
                                          ""
                                          )
                                      .arg(tx->stationName).arg(tx->vswr, 0, 'f', 3).arg(tx->fwdPowerWatt, 0, 'f', 3).arg(tx->rwdPowerWatt, 0, 'f', 3);
                sendLineNotify(message);
            }
        }
        count++;
    }
}

void MainWindow::sendAllRoleToQml(int id)
{
    qDebug() << "sendAllRoleToQml" << "role_list::" << role_list.size();
    // QString message;
    Q_FOREACH(role *_role, role_list)
    {
        if ((id == 0) || (id == _role->id))
        {
            _role->currentActive = false;
            if (_role->id == currentRoleSelected)
                _role->currentActive = true;
            // message = QString("{"
            //                   "\"menuID\"               :\"listRole\", "
            //                   "\"index\"                :%1, "
            //                   "\"name\"                 :\"%2\", "
            //                   "\"chId1\"                :%3, "
            //                   "\"chId2\"                :%4, "
            //                   "\"chId3\"                :%5, "
            //                   "\"chId4\"                :%6, "
            //                   "\"chId5\"                :%7, "
            //                   "\"chId6\"                :%8, "
            //                   "\"chId7\"                :%9, "
            //                   "\"chId8\"                :%10, "
            //                   "\"chId9\"                :%11, "
            //                   "\"chId10\"               :%12, "
            //                   "\"chId11\"               :%13, "
            //                   "\"chId12\"               :%14, "
            //                   "\"chId13\"               :%15, "
            //                   "\"chId14\"               :%16, "
            //                   "\"chId15\"               :%17, "
            //                   "\"chId16\"               :%18, "
            //                   "\"visible\"              :%19, "
            //                   "\"currentActive\"        :%20, "
            //                   "\"rs232Id1\"             :%21, "
            //                   "\"rs232Id2\"             :%22 "
            //                   "}"
            //                   )
            //               .arg(_role->id)
            //               .arg(_role->name)
            //               .arg(_role->tx_list.at(0))
            //               .arg(_role->tx_list.at(1))
            //               .arg(_role->tx_list.at(2))
            //               .arg(_role->tx_list.at(3))
            //               .arg(_role->tx_list.at(4))
            //               .arg(_role->tx_list.at(5))
            //               .arg(_role->tx_list.at(6))
            //               .arg(_role->tx_list.at(7))
            //               .arg(_role->tx_list.at(8))
            //               .arg(_role->tx_list.at(9))
            //               .arg(_role->tx_list.at(10))
            //               .arg(_role->tx_list.at(11))
            //               .arg(_role->tx_list.at(12))
            //               .arg(_role->tx_list.at(13))
            //               .arg(_role->tx_list.at(14))
            //               .arg(_role->tx_list.at(15))
            //               .arg(_role->visible)
            //               .arg(_role->currentActive)
            //               .arg(_role->rs232Id1)
            //               .arg(_role->rs232Id2)
            //     ;

            QJsonDocument jsonDoc;
            QJsonObject Param;
            QString message;
            Param.insert("menuID", "listRole");
            Param.insert("index", _role->id);
            Param.insert("name",  _role->name);

            // บังคับออก field chId1..chId16 เสมอ แต่ป้องกัน out-of-range
            for (int i = 0; i < 16; ++i) {
                int val = (i < _role->tx_list.size()) ? _role->tx_list.at(i) : 0;
                Param.insert(QString("chId%1").arg(i + 1), val);
            }
            Param.insert("visible", _role->visible);
            Param.insert("rs232Id1", _role->rs232Id1);
            Param.insert("rs232Id2", _role->rs232Id2);
            Param.insert("currentRoleSelected", currentRoleSelected);
            jsonDoc.setObject(Param);
            message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
            qDebug() << "message listRole:" << message;
            emit cppCommand(message);
            chatServer->broadcastMessage(message);
        }
        if((id != 0) & (id == _role->id)) break;
    }
}
void MainWindow::sendtoqml(QString jsonData)
{
    emit cppCommand(jsonData);
    QJsonDocument d = QJsonDocument::fromJson(jsonData.toUtf8());
    QJsonObject command = d.object();
    QString getCommand =  QJsonValue(command["menuID"]).toString();
    if (getCommand == "CTRLTEMP")
    {
        double radioTemp = QJsonValue(command["CTRLtemp"]).toDouble();
        if (QJsonValue(command["iCom_ttyDev"]).toString() == "ttyTHS1")
        {
            if ((radioTemp >= radio_temp_max) & (radio1_temp_failed == false))
            {
                QString radioName = "";
                Q_FOREACH(transmitter *tx, view_transmitter_list){
                    if(tx->visible) radioName = tx->stationName;
                    break;
                }
                radio1_temp_failed = true;
                QString message = QString("%1\n"
                                          "RADIO 1\n"
                                          "RADIO TEMP WARNING!\n"
                                          "Radio Temperature: %2°C"
                                          )
                                      .arg(radioName).arg(radioTemp, 0, 'f', 2);
                sendLineNotify(message);
            }
            else if ((radioTemp < radio_temp_max) & (radio1_temp_failed == true))
            {
                QString radioName = "";
                Q_FOREACH(transmitter *tx, view_transmitter_list){
                    if(tx->visible) radioName = tx->stationName;
                    break;
                }
                radio1_temp_failed = false;
                QString message = QString("%1\n"
                                          "RADIO 1\n"
                                          "RADIO TEMP NORMAL\n"
                                          "Radio Temperature: %2°C"
                                          )
                                      .arg(radioName).arg(radioTemp, 0, 'f', 2);
                sendLineNotify(message);
            }
        }
        else if (QJsonValue(command["iCom_ttyDev"]).toString() == "ttyTHS2")
        {
            if ((radioTemp >= radio_temp_max) & (radio2_temp_failed == false))
            {
                radio2_temp_failed = true;
                QString message = QString("RADIO 2\n"
                                          "RADIO TEMP WARNING!\n"
                                          "Radio Temperature: %1°C"
                                          )
                                      .arg(radioTemp, 0, 'f', 2);
                sendLineNotify(message);
            }
            else if ((radioTemp < radio_temp_max) & (radio2_temp_failed == true))
            {
                radio2_temp_failed = false;
                QString message = QString("RADIO 2\n"
                                          "RADIO TEMP NORMAL\n"
                                          "Radio Temperature: %1°C"
                                          )
                                      .arg(radioTemp, 0, 'f', 2);
                sendLineNotify(message);
            }
        }
    }
}

void MainWindow::cppSubmitTextFiled(QString qmlJson)
{
    QJsonDocument d = QJsonDocument::fromJson(qmlJson.toUtf8());
    QJsonObject command = d.object();
    QString getCommand =  QJsonValue(command["menuID"]).toString();
    // qDebug() << "c++:" << "getCommand" << getCommand << command;

    if (QJsonValue(command["ttyDev"]).toString() == "ttyTHS1")
    {
        emit sentToserial(qmlJson, "ttyTHS1");
    }
    else if (QJsonValue(command["ttyDev"]).toString() == "ttyTHS2")
    {
        emit sentToserial(qmlJson, "ttyTHS2");
    }
    else if (getCommand == "Component.onCompleted")
    {
        qDebug() << "Component.onCompleted";
        // readXMLConfigFile();
        sendAllTransmitterToQml(0);
        sendAllRoleToQml(0);
        sendOidListCommand(0);
        QString message = QString("{"
                                  "\"menuID\"   :\"currentRoleSelected\", "
                                  "\"id\"       :%1 }").arg(currentRoleSelected);
        emit cppCommand(message);

        sendAllTransmitterInfoToQml(0);
        quint8 dhcpmethodInt;
        if (eth0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns,"",eth0.macAddress,"eth0");

        dhcpmethodInt=0;
        if (wlan0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,wlan0.ipaddress,wlan0.subnet,wlan0.gateway,wlan0.pridns,wlan0.secdns,"",wlan0.macAddress,"wlan0");

        dhcpmethodInt=0;
        if (Hotspot.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns,"",Hotspot.macAddress,"Hotspot");

        if (ntp)
        {
            system("sudo systemctl restart systemd-timesyncd.service");
        }

        QJsonDocument jsonDoc;
        QJsonObject Param;
        Param.insert("menuID", "pwdMonitor");
        Param.insert("pwdMonitor", pwdMonitor);
        jsonDoc.setObject(Param);
        QString pwdMonitorMessage = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        emit cppCommand(pwdMonitorMessage);

        logoutTimeSignal(logout);

        int dateTimeMethod;
        if (ntp){
            dateTimeMethod = 1;
        }else{
            dateTimeMethod = 2;
        }

        QString messages = QString("{\"menuID\":\"system\", \"SwVersion\":\"%1\", \"HwVersion\":\"%2\", \"dateTimeMethod\":\"%3\", \"ntpServer\":\"%4\", \"location\":\"%5\"}")
                               .arg(SwVersion).arg(HwVersion).arg(dateTimeMethod).arg(ntpServer).arg(timeLocation);
        emit cppCommand(messages);

    }
    else if (getCommand == "updateTransmitter")
    {
        transmitter tx;
        tx.txIndex = QJsonValue(command["transmitterID"]).toInt();
        tx.stationName = QJsonValue(command["name"]).toString();
        tx.ipAddress = QJsonValue(command["ipaddress"]).toString();
        tx.maxFwdPowerWatt = QJsonValue(command["maxPower"]).toDouble();
        tx.alertPowerWatt = QJsonValue(command["alertFwdPowerWatt"]).toDouble();
        tx.warningPowerWatt = QJsonValue(command["warningFwdPowerWatt"]).toDouble();
        tx.alertRssi = QJsonValue(command["alertRssi"]).toDouble();
        tx.alertVSWR = QJsonValue(command["alertVSWR"]).toDouble();
        tx.warningRssi = QJsonValue(command["warningRssi"]).toDouble();
        tx.warningVSWR = QJsonValue(command["warningVSWR"]).toDouble();
        tx.interval = QJsonValue(command["interval"]).toInt();
        tx.frequency = QJsonValue(command["frequency"]).toInt();
        tx.receive_enable = QJsonValue(command["receive_enable"]).toInt();
        tx.receive_ipaddress = QJsonValue(command["receive_ipaddress"]).toString();
        tx.oid = QJsonValue(command["oid"]).toInt();
        qDebug() << "tx.maxFwdPowerWatt::" << tx.maxFwdPowerWatt
                 << " tx.alertPowerWatt::" << tx.alertPowerWatt
                 << " tx.warningPowerWatt::" << tx.warningPowerWatt
                 << " tx.alertRssi::" << tx.alertRssi
                 << " tx.alertVSWR::" << tx.alertVSWR
                 << " tx.warningRssi::" << tx.warningRssi
                 << " tx.warningVSWR::" << tx.warningVSWR;

        qDebug() << "updateTransmitter OBJ << " << command;
        // qDebug() << "tx.receive_enable toInt" << QJsonValue(command["receive_enable"]).toInt()
        //          << " tx.receive_enable toBool" << QJsonValue(command["receive_enable"]).toBool()
        //          << " tx.receive_enable toString" << QJsonValue(command["receive_enable"]).toString();
        Q_FOREACH(transmitter *_tx, all_transmitter_list)
        {
            if(_tx->txIndex == tx.txIndex)
            {
                _tx->stationName = tx.stationName;
                _tx->ipAddress = tx.ipAddress;
                _tx->maxFwdPowerWatt = tx.maxFwdPowerWatt;
                _tx->alertPowerWatt = tx.alertPowerWatt;
                _tx->warningPowerWatt = tx.warningPowerWatt;
                _tx->alertRssi = tx.alertRssi;
                _tx->alertVSWR = tx.alertVSWR;
                _tx->warningRssi = tx.warningRssi;
                _tx->warningVSWR = tx.warningVSWR;
                _tx->interval = tx.interval;
                _tx->frequency = tx.frequency;
                _tx->receive_enable = tx.receive_enable;
                _tx->receive_ipaddress = tx.receive_ipaddress;
                _tx->oid = tx.oid;

                int idx = tx.oid - 1;
                qDebug() << "idx << " << _tx->txIndex << " >>, tx.txIndex << " << tx.txIndex << " >>";
                qDebug() << "idx << " << idx << " >>, tx.oid - 1 << " << (tx.oid - 1) << " >>.";
                QJsonDocument jsonDoc;
                QJsonObject Param;
                if(tx.receive_enable) {
                    Param.insert("menuID",       "updateRxSnmpConfig");
                    Param.insert("hasRxRadio",   tx.receive_enable);
                    Param.insert("ip",           tx.receive_ipaddress);
                    if (idx >= 0 && idx < oidList.size()) {
                        Param.insert("oidFrequency", oidList[idx].oidFrequency);
                        Param.insert("oidRssi",      oidList[idx].oidRssi);
                        Param.insert("oidStatus",    oidList[idx].oidStatus);
                        Param.insert("oidSqlLevel",  oidList[idx].oidSqlLevel);
                    } else {
                        Param.insert("oidFrequency", "");
                        Param.insert("oidRssi",      "");
                        Param.insert("oidStatus",    "");
                        Param.insert("oidSqlLevel",  "");
                    }
                } else {
                    Param.insert("menuID",       "updateRxSnmpConfig");
                    Param.insert("hasRxRadio",   false);  // เดิม true แต่น่าจะเป็น false เมื่อ receive_enable = false
                    Param.insert("ip",           "");
                    Param.insert("oidFrequency", "");
                    Param.insert("oidRssi",      "");
                    Param.insert("oidStatus",    "");
                    Param.insert("oidSqlLevel",  "");
                }
                jsonDoc.setObject(Param);
                QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                qDebug() << tx.maxFwdPowerWatt<< "tx.maxFwdPowerWatt send to power sensor message::" << _tx->socketClient->isConnected << " tx.receive_enable" << tx.receive_enable;
                if(_tx->socketClient->isConnected)
                    emit socketClientsendMessage(message);

                jsonDoc = QJsonDocument();
                Param = QJsonObject();
                message = QString();

                Param.insert("menuID", "setWarnParm");
                Param.insert("vswrWarning", tx.warningVSWR);
                Param.insert("vswrAlert", tx.alertVSWR);
                Param.insert("lowPowerWarning", tx.warningPowerWatt);
                Param.insert("lowPowerAlert", tx.alertPowerWatt);
                Param.insert("devicePower", tx.maxFwdPowerWatt*1000);
                Param.insert("deviceName", tx.stationName);
                qDebug() << "oidList size:" << oidList.size() << " tx.oid" << tx.oid;
                if (idx >= 0 && idx < oidList.size())
                    Param.insert("deviceFrequency", oidList[idx].oidFrequency);
                else
                    Param.insert("deviceFrequency", "");

                jsonDoc.setObject(Param);
                message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                qDebug() << "send to power sensor message::" << message;
                if(_tx->socketClient->isConnected)
                    emit socketClientsendMessage(message);

                jsonDoc = QJsonDocument();
                Param = QJsonObject();
                message = QString();
                Param.insert("menuID", "getWarnParm");
                Param.insert("oid", _tx->oid);
                Param.insert("name", _tx->stationName);
                Param.insert("freq", _tx->frequency);
                Param.insert("receive_enable", _tx->receive_enable);
                Param.insert("receive_ipaddress", _tx->receive_ipaddress);
                Param.insert("txIndex", _tx->txIndex);
                jsonDoc.setObject(Param);
                message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                qDebug() << "getWarnParm oid << " << message << " >>.";
                emit cppCommand(message);

                break;
            }
        }

        Q_FOREACH(transmitter *_tx, view_transmitter_list)
        {
            qDebug() << "Q_FOREACH(transmitter *_tx, view_transmitter_list):: <<" << _tx->txIndex << tx.txIndex;
            if(_tx->txIndex == tx.txIndex)
            {
                qDebug() << "if(_tx->txIndex == tx.txIndex)";
                if (_tx->socketClient->isConnected)
                    _tx->socketClient->m_webSocket.close();
                _tx->stationName = tx.stationName;
                _tx->ipAddress = tx.ipAddress;
                _tx->maxFwdPowerWatt = tx.maxFwdPowerWatt;
                _tx->alertPowerWatt = tx.alertPowerWatt;
                _tx->warningPowerWatt = tx.warningPowerWatt;
                _tx->alertRssi = tx.alertRssi;
                _tx->alertVSWR = tx.alertVSWR;
                _tx->warningRssi = tx.warningRssi;
                _tx->warningVSWR = tx.warningVSWR;
                _tx->interval = tx.interval;
                _tx->frequency = tx.frequency;
                _tx->receive_enable = tx.receive_enable;
                _tx->receive_ipaddress = tx.receive_ipaddress;
                _tx->oid = tx.oid;
                // QJsonDocument jsonDoc;
                // QJsonObject Param;
                // Param.insert("menuID", "getWarnParm");
                // Param.insert("oid", _tx->oid);
                // Param.insert("txIndex", _tx->txIndex);
                // jsonDoc.setObject(Param);
                // QString messages = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
                // qDebug() << "getWarnParm oid << " << messages << " >>.";
                // emit cppCommand(messages);
                break;
            }
        }


        qDebug() << "tx.alertPowerWatt::" << tx.alertPowerWatt
                 << " tx.warningPowerWatt::" << tx.warningPowerWatt
                 << " tx.oid::" << tx.oid;
        sendAllTransmitterToQml(tx.txIndex);
        sendAllTransmitterInfoToQml(tx.txIndex);
        emit updateTransmitterSignal(tx.txIndex,tx.maxFwdPowerWatt,tx.alertPowerWatt,tx.warningPowerWatt,tx.alertRssi,tx.warningRssi,tx.interval,tx.alertVSWR,tx.warningVSWR,tx.stationName,tx.frequency,tx.ipAddress,tx.receive_enable,tx.receive_ipaddress,tx.oid);

        for (transmitter *_tx : view_transmitter_list)
        {
            qDebug() << "send to Powersensor step 1";
            if (!_tx)
                continue;
            // _tx->debugPrint();
            if (_tx->txIndex == tx.txIndex)
            {
                qDebug() << "send to Powersensor step 2 <<"
                         << _tx->txIndex
                         << "_tx->oid <<"
                         << _tx->oid
                         << ">> oidList.size()"
                         << oidList.size();

                if (oidList.isEmpty()) {
                    qDebug() << "oidList is empty, return";
                    return;
                }

                if (_tx->oid <= 0) {
                    qDebug() << "invalid _tx->oid =" << _tx->oid << ", return";
                    return;
                }

                int oidIndex = _tx->oid - 1;
                if (oidIndex < 0 || oidIndex >= oidList.size()) {
                    qDebug() << "oid index out of range, oidIndex =" << oidIndex
                             << "oidList.size() =" << oidList.size();
                    return;
                }

                if (_tx->socketClient && _tx->socketClient->isConnected) {
                    _tx->socketClient->m_webSocket.close();
                }

                const OidCommand &oidCmd = oidList.at(oidIndex);

                QJsonObject obj;
                obj["name"] = oidCmd.name;
                obj["hasRxRadio"] = _tx->receive_enable;
                obj["ip"] = _tx->receive_ipaddress;
                obj["oidFrequency"] = oidCmd.oidFrequency;
                obj["oidRssi"] = oidCmd.oidRssi;
                obj["oidStatus"] = oidCmd.oidStatus;
                obj["oidSqlLevel"] = oidCmd.oidSqlLevel;

                QJsonDocument doc(obj);
                QString jsonString = QString::fromUtf8(doc.toJson(QJsonDocument::Compact));

                qDebug() << "send to Powersensor <<" << jsonString;
                emit socketClientsendMessage(jsonString);
                break;
            }
        }
    }
    else if (getCommand == "updateSNMP")
    {
        qDebug() << "========== updateSNMP ==========";
        qDebug() << "raw command =" << QJsonDocument(command).toJson(QJsonDocument::Compact);

        // dump ทุก key ที่มี
        qDebug() << "command keys =" << command.keys();

        int id = QJsonValue(command["id"]).toInt();

        QString name = QJsonValue(command["name"]).toString().trimmed();
        if (name.isEmpty())
            name = QJsonValue(command["profileName"]).toString().trimmed();
        if (name.isEmpty())
            name = QJsonValue(command["radioModel"]).toString().trimmed();

        // ห้ามใช้ || true เพราะจะ true ตลอด
        bool hasRxRadio = false;
        hasRxRadio = QJsonValue(command["hasRxRadio"]).toBool() || false;

        QString ip = QJsonValue(command["ip"]).toString().trimmed();
        QString oidFrequency = QJsonValue(command["oidFrequency"]).toString().trimmed();
        QString oidRssi = QJsonValue(command["oidRSSI"]).toString().trimmed();
        QString oidStatus = QJsonValue(command["oidRadioStatus"]).toString().trimmed();
        QString oidSqlLevel = QJsonValue(command["oidSQLLevel"]).toString().trimmed();

        // รองรับทั้งชื่อใหม่และชื่อเก่า
        QString snmpCommunity = QJsonValue(command["snmpCommunity"]).toString().trimmed();
        if (snmpCommunity.isEmpty())
            snmpCommunity = QJsonValue(command["community"]).toString().trimmed();

        QString snmpPort = QJsonValue(command["snmpPort"]).toString().trimmed();
        if (snmpPort.isEmpty())
            snmpPort = QJsonValue(command["port"]).toString().trimmed();

        int pollInterval = 0;
        if (command.contains("pollInterval"))
            pollInterval = QJsonValue(command["pollInterval"]).toInt();
        if (pollInterval <= 0)
            pollInterval = QJsonValue(command["intervalMs"]).toInt();

        // fallback
        if (snmpCommunity.isEmpty())
            snmpCommunity = "public";
        if (snmpPort.isEmpty())
            snmpPort = "161";
        if (pollInterval <= 0)
            pollInterval = 2000;

        qDebug() << "parsed id           =" << id;
        qDebug() << "parsed name         =" << name;
        qDebug() << "parsed hasRxRadio   =" << hasRxRadio;
        qDebug() << "parsed ip           =" << ip;
        qDebug() << "parsed oidFrequency =" << oidFrequency;
        qDebug() << "parsed oidRssi      =" << oidRssi;
        qDebug() << "parsed oidStatus    =" << oidStatus;
        qDebug() << "parsed oidSqlLevel  =" << oidSqlLevel;
        qDebug() << "parsed snmpCommunity=" << snmpCommunity;
        qDebug() << "parsed snmpPort     =" << snmpPort;
        qDebug() << "parsed pollInterval =" << pollInterval;

        if (id <= 0) {
            qWarning() << "[updateSNMP] invalid id =" << id;
        }

        if (name.isEmpty()) {
            qWarning() << "[updateSNMP] name is empty";
        }

        if (oidFrequency.isEmpty()) {
            qWarning() << "[updateSNMP] oidFrequency is empty";
        }

        qDebug() << "emit updateOidCommand(...)";
        emit updateOidCommand(id, name, hasRxRadio, ip,
                              oidFrequency, oidRssi,
                              oidStatus, oidSqlLevel,
                              snmpCommunity, snmpPort, pollInterval);

        qDebug() << "========== updateSNMP done ==========";
    }
    else if (getCommand == "addTransmitter")
    {
        qDebug() << "maxPower::" << QJsonValue(command["maxPower"]).toInt();;
        transmitter *tx;
        tx = new transmitter;
        if (all_transmitter_list.size() > 0)
            tx->txIndex = all_transmitter_list.at(all_transmitter_list.size()-1)->txIndex+1;
        else
            tx->txIndex = 1;
        tx->stationName = QJsonValue(command["name"]).toString();
        tx->ipAddress = QJsonValue(command["ipaddress"]).toString();
        tx->maxFwdPowerWatt = QJsonValue(command["maxPower"]).toInt();
        tx->alertPowerWatt = QJsonValue(command["alertFwdPowerWatt"]).toInt();
        tx->warningPowerWatt = QJsonValue(command["warningFwdPowerWatt"]).toInt();
        tx->alertRssi = QJsonValue(command["alertRssi"]).toDouble();
        tx->alertVSWR = QJsonValue(command["alertVSWR"]).toDouble();
        tx->warningRssi = QJsonValue(command["warningRssi"]).toDouble();
        tx->warningVSWR = QJsonValue(command["warningVSWR"]).toDouble();
        tx->interval = QJsonValue(command["interval"]).toInt();
        tx->frequency = QJsonValue(command["frequency"]).toInt();
        tx->receive_enable = QJsonValue(command["receive_enable"]).toBool();
        tx->receive_ipaddress = QJsonValue(command["receive_ipaddress"]).toString();
        tx->oid = QJsonValue(command["oid"]).toInt();
        tx->socketClient = new SocketClient;

        connect(tx->socketClient,SIGNAL(TextMessageReceived(QString ,int , QString ))
                ,this,SLOT(TextMessageReceived(QString, int, QString)));
        connect(tx->socketClient,SIGNAL(closed(int , QString ))
                ,this,SLOT(socketClientClosed(int, QString)));
        connect(this,SIGNAL(socketClientsendMessage(QString ))
                ,tx->socketClient,SLOT(sendMessageToSensor(QString)));
        connect(tx->socketClient,SIGNAL(connected(QString)),this,SLOT(connected(QString)));


        all_transmitter_list.append(tx);
        sendAllTransmitterToQml(tx->txIndex);
        emit insertTransmitterSignal(tx->txIndex,tx->maxFwdPowerWatt,tx->alertPowerWatt,tx->warningPowerWatt,tx->alertRssi,tx->warningRssi,tx->interval,tx->alertVSWR,tx->warningVSWR,tx->stationName,tx->frequency,tx->ipAddress,tx->receive_enable,tx->receive_ipaddress,tx->oid);
        // writeXMLConfigFile();
    }
    else if (getCommand == "addSNMP")
    {
        OidCommand oid;
        qWarning() << "oidList.size:" << oidList.size() << " command <<" << command;

        oid.id = oidList.isEmpty() ? 1 : oidList.last().id + 1;

        oid.name         = QJsonValue(command["name"]).toString();
        oid.hasRxRadio   = QJsonValue(command["hasRxRadio"]).toBool();
        oid.ip           = QJsonValue(command["ip"]).toString();
        oid.oidFrequency = QJsonValue(command["oidFrequency"]).toString();
        oid.oidRssi      = QJsonValue(command["oidRSSI"]).toString();
        oid.oidStatus    = QJsonValue(command["oidRadioStatus"]).toString();
        oid.oidSqlLevel  = QJsonValue(command["oidSQLLevel"]).toString();
        oid.snmpCommunity = QJsonValue(command["community"]).toString();
        oid.snmpPort = QJsonValue(command["port"]).toString();
        oid.pollInterval = QJsonValue(command["intervalMs"]).toInt();
        oid.visible      = true;

        oidList.append(oid);
        sendOidListCommand(oid.id);
        emit insertOidCommand(oid.id, oid.name, oid.hasRxRadio, oid.ip,
                              oid.oidFrequency, oid.oidRssi,
                              oid.oidStatus, oid.oidSqlLevel,
                              oid.snmpCommunity, oid.snmpPort, oid.pollInterval);
    }
    else if (getCommand == "removeTransmitter")
    {
        int removeTxIndex = QJsonValue(command["id"]).toInt();

        if (removeTxIndex <= 0)
            return;

        qWarning() << "[REMOVE TX] request removeTxIndex =" << removeTxIndex;

        transmitter *removedTx = nullptr;

        /*
     * 1) Mark in all_transmitter_list
     *    ยังไม่ delete object ทันที เพื่อเลี่ยง crash จาก signal/socket callback ที่อาจยังค้างอยู่
     */
        Q_FOREACH(transmitter *_tx, all_transmitter_list)
        {
            if (_tx && _tx->txIndex == removeTxIndex)
            {
                removedTx = _tx;

                _tx->visible = false;
                _tx->connectionStatus = false;
                _tx->insertDataLogger = false;
                _tx->insertLineSeries = false;
                _tx->disconnectInsertLocked = true;

                if (_tx->socketClient)
                {
                    if (_tx->socketClient->isConnected)
                    {
                        qWarning() << "[REMOVE TX] close socket txIndex =" << _tx->txIndex;
                        _tx->socketClient->m_webSocket.close();
                    }

                    _tx->socketClient->isConnected = false;
                }

                break;
            }
        }

        if (!removedTx)
        {
            qWarning() << "[REMOVE TX] tx not found =" << removeTxIndex;
            return;
        }

        /*
     * 2) Remove from view_transmitter_list จริง ๆ
     *    สำคัญมาก เพราะ timerProcess ใช้ list นี้
     */
        for (int i = view_transmitter_list.size() - 1; i >= 0; --i)
        {
            transmitter *_tx = view_transmitter_list.at(i);

            if (_tx && _tx->txIndex == removeTxIndex)
            {
                qWarning() << "[REMOVE TX] remove from view_transmitter_list txIndex =" << removeTxIndex;
                view_transmitter_list.removeAt(i);
            }
        }

        /*
     * 3) Remove from current tx_list ด้วย
     *    ไม่อย่างนั้น getMonitorPage / selectedRole อาจ rebuild กลับมาอีก
     */
        for (int i = 0; i < tx_list.size(); ++i)
        {
            if (tx_list[i] == removeTxIndex)
            {
                tx_list[i] = 0;
            }
        }

        /*
     * 4) Remove from every role slot
     */
        Q_FOREACH(role *_role, role_list)
        {
            if (!_role)
                continue;

            for (int i = 0; i < _role->tx_list.size(); ++i)
            {
                if (_role->tx_list[i] == removeTxIndex)
                {
                    _role->tx_list[i] = 0;
                }
            }
        }

        /*
     * 5) Remove device IP from dashboard counter if exists
     */
        if (!removedTx->ipAddress.isEmpty())
        {
            while (dev.ip.removeOne(removedTx->ipAddress))
            {
                if (dev.connect > 0)
                    dev.connect--;
            }
        }

        /*
     * 6) Update all_device / disconnect count ใหม่
     */
        dev.all_device = 0;

        Q_FOREACH(role *r, role_list)
        {
            if (r && r->currentActive)
            {
                for (int i = 0; i < r->tx_list.size(); ++i)
                {
                    if (r->tx_list.at(i) != 0)
                        dev.all_device++;
                }

                break;
            }
        }

        dev.disconnect = dev.all_device - dev.connect;
        if (dev.disconnect < 0)
            dev.disconnect = 0;

        /*
     * 7) Notify UI
     *    sendAllTransmitterToQml(removeTxIndex) ส่งตัวที่ถูกลบพร้อม visible=false
     *    sendAllTransmitterInfoToQml(0) ส่งเฉพาะตัวที่ยังอยู่ ถ้าเราใส่ guard visible แล้ว
     */
        sendAllTransmitterToQml(removeTxIndex);
        sendAllTransmitterInfoToQml(0);
        sendAllRoleToQml(0);

        QJsonObject pageObj;
        pageObj.insert("menuID", "view_update_Page");
        pageObj.insert("all_device", dev.all_device);
        pageObj.insert("connect", dev.connect);
        pageObj.insert("disconnect", dev.disconnect);
        pageObj.insert("roleName", getRoleNameById(currentRoleSelected));

        QString pageMsg = QString::fromUtf8(QJsonDocument(pageObj).toJson(QJsonDocument::Compact));
        chatServer->broadcastMessage(pageMsg);

        /*
     * 8) Delete from database config
     */
        emit deleteTransmitterSignal(removeTxIndex);

        /*
     * 9) ถ้าระบบยังใช้ XML config อยู่ ควรเปิดไว้
     *    เพราะ writeXMLConfigFile() เขียนเฉพาะ tx->visible == true
     */
        // writeXMLConfigFile();

        qWarning() << "[REMOVE TX] done removeTxIndex =" << removeTxIndex
                   << "view_transmitter_list size =" << view_transmitter_list.size()
                   << "all_transmitter_list size =" << all_transmitter_list.size();
    }
    else if (getCommand == "removeSNMP")
    {
        int id = QJsonValue(command["id"]).toInt();
        qDebug() << "removeSNMP::" << id;
        emit deleteOidCommandById(id);
        sendOidListCommand(id);
    }
    else if (getCommand == "updaterole")
    {
        qDebug() << "updaterole";
        role updateRole;
        updateRole.id = QJsonValue(command["roleID"]).toInt();
        updateRole.name = QJsonValue(command["roleName"]).toString();
        Q_FOREACH(role *_role, role_list)
        {
            if(_role->id == updateRole.id)
            {
                qDebug() << "updaterole step 1 it's okay";
                _role->name = updateRole.name;
                _role->tx_list.clear();
                _role->tx_list.append(QJsonValue(command["txID1"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID2"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID3"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID4"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID5"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID6"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID7"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID8"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID9"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID10"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID11"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID12"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID13"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID14"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID15"]).toInt());
                _role->tx_list.append(QJsonValue(command["txID16"]).toInt());
                _role->rs232Id1 = QJsonValue(command["rs232ID1"]).toString() == "true";
                _role->rs232Id2 = QJsonValue(command["rs232ID2"]).toString() == "true";
                emit updateRoleSignal(_role->id,_role->name,_role->tx_list,_role->rs232Id1,_role->rs232Id2);
                if (_role->id == currentRoleSelected)
                {
                    tx_list.clear();
                    tx_list = _role->tx_list;

                    if (_role->rs232Id1)
                    {
                        // system("systemctl restart iComSerialController1.service");
                    }
                    else {
                        // system("systemctl stop iComSerialController1.service");
                    }

                    if (_role->rs232Id2)
                    {
                        // system("systemctl restart iComSerialController2.service");
                    }
                    else {
                        // system("systemctl stop iComSerialController2.service");
                    }
                    QString message = QString("{"
                                              "\"menuID\"   :\"currentRoleSelected\", "
                                              "\"id\"       :%1 }").arg(currentRoleSelected);
                    emit cppCommand(message);
                }
                break;
            }
        }

        if (updateRole.id == currentRoleSelected)
        {
            Q_FOREACH(transmitter *_tx, view_transmitter_list)
            {
                qDebug() << "updaterole step 2 it's okay";
                if (_tx->socketClient->isConnected)
                {
                    _tx->socketClient->isConnected = false;
                    _tx->connectionStatus = false;
                    _tx->endLog = QDateTime::currentDateTime();
                    _tx->startLog = _tx->startConnect;
                    _tx->log_eventDuration = _tx->endLog.toSecsSinceEpoch() - _tx->startLog.toSecsSinceEpoch();
                    qDebug() << "updaterole myDatabase->insertDataLogger";
                    // myDatabase->insertDataLogger(_tx->txIndex,_tx->fwdPowerWatt,_tx->fwdPowerDB,_tx->maxFwdPowerWatt,_tx->rwdPowerWatt,_tx->rwdPowerDB,_tx->vswr,_tx->connectionStatus,_tx->stationName,_tx->frequency,_tx->log_eventDuration,_tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),_tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                    _tx->socketClient->m_webSocket.close();
                }
                if (_tx->visible)
                {
                    _tx->visible=false;
                    sendAllTransmitterInfoToQml(_tx->txIndex);
                    _tx->visible=true;
                }
            }

            view_transmitter_list.clear();
            if (tx_list.size() > 0)
            {
                Q_FOREACH(int txId, tx_list)
                {
                    qDebug() << "updaterole step 3 it's okay";
                    Q_FOREACH(transmitter *tx, all_transmitter_list)
                    {
                        if ((txId != 0) & (txId == tx->txIndex))
                        {
                            view_transmitter_list.append(tx);
                        }
                    }
                }

            }

            sendAllTransmitterInfoToQml(0);
        }
        qDebug() << "updaterole step 4 it's okay";
        sendAllRoleToQml(updateRole.id);
        qDebug() << "updaterole step 5 it's okay";
        // writeXMLConfigFile();
    }
    else if (getCommand == "addrole")
    {
        role *newRole;
        newRole = new role;
        if(role_list.size() > 0)
            newRole->id = role_list.at(role_list.size()-1)->id+1;
        else
            newRole->id = 1;
        newRole->name = QJsonValue(command["roleName"]).toString();
        newRole->tx_list.append(QJsonValue(command["txID1"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID2"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID3"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID4"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID5"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID6"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID7"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID8"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID9"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID10"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID11"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID12"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID13"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID14"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID15"]).toInt());
        newRole->tx_list.append(QJsonValue(command["txID16"]).toInt());
        newRole->rs232Id1 = QJsonValue(command["rs232ID1"]).toString() == "true";
        newRole->rs232Id2 = QJsonValue(command["rs232ID2"]).toString() == "true";
        qDebug() << "newRole size:" << newRole->tx_list.size();
        role_list.append(newRole);
        sendAllRoleToQml(newRole->id);
        emit insertRoleSignal(newRole->id,newRole->name,newRole->tx_list,newRole->rs232Id1,newRole->rs232Id2);
        // writeXMLConfigFile();
    }
    else if (getCommand == "removeRole")
    {
        int removeRoleId = QJsonValue(command["id"]).toInt();

        if (removeRoleId <= 0)
        {
            qWarning() << "removeRole invalid id:" << removeRoleId;
            return;
        }

        role *targetRole = nullptr;

        /*
     * Mark role as removed/invisible first.
     * Do not remove from role_list yet because we still need to notify UI.
     */
        Q_FOREACH(role *_role, role_list)
        {
            if (_role && _role->id == removeRoleId)
            {
                _role->visible = false;
                _role->currentActive = false;
                targetRole = _role;
                break;
            }
        }

        if (!targetRole)
        {
            qWarning() << "removeRole role not found:" << removeRoleId;
            return;
        }

        /*
     * If removing the currently active role, stop monitoring the current view only.
     * A Role/Site is only a grouping/mapping. Removing it must NOT hide or delete
     * transmitter devices from the global transmitter list.
     */
        if (removeRoleId == currentRoleSelected)
        {
            Q_FOREACH(transmitter *_tx, view_transmitter_list)
            {
                if (!_tx)
                    continue;

                if (_tx->socketClient && _tx->socketClient->isConnected)
                {
                    _tx->connectionStatus = false;
                    _tx->endLog = QDateTime::currentDateTime();
                    _tx->startLog = _tx->startConnect;
                    _tx->log_eventDuration =
                        _tx->endLog.toSecsSinceEpoch() - _tx->startLog.toSecsSinceEpoch();

                    qDebug() << "removeRole close transmitter socket:"
                             << "txIndex =" << _tx->txIndex
                             << "duration =" << _tx->log_eventDuration;

                    /*
                 * If you want to save datalogger when role is removed,
                 * enable this again after confirming DB schema/signature.
                 */
                    // myDatabase->insertDataLogger(
                    //     _tx->txIndex,
                    //     _tx->fwdPowerWatt,
                    //     _tx->fwdPowerDB,
                    //     _tx->maxFwdPowerWatt,
                    //     _tx->rwdPowerWatt,
                    //     _tx->rwdPowerDB,
                    //     _tx->vswr,
                    //     _tx->connectionStatus,
                    //     _tx->stationName,
                    //     _tx->frequency,
                    //     _tx->log_eventDuration,
                    //     _tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),
                    //     _tx->endLog.toString("yyyy-MM-dd hh:mm:ss")
                    // );

                    _tx->socketClient->m_webSocket.close();
                    _tx->socketClient->isConnected = false;
                }

                /*
             * Important:
             * Do NOT set _tx->visible = false here.
             * visible=false means "delete/hide transmitter device" for the frontend.
             * Removing a Site must only detach the mapping, not remove the device.
             */
                _tx->insertDataLogger = false;
                _tx->insertLineSeries = false;
                _tx->disconnectInsertLocked = false;
            }

            view_transmitter_list.clear();
            tx_list.clear();
            dev.ip.clear();
            dev.all_device = 0;
            dev.connect = 0;
            dev.disconnect = 0;

            currentRoleSelected = -1;
            emit updateRoleSelectionSignal(currentRoleSelected);

            QString message = QString("{"
                                      "\"menuID\"   :\"currentRoleSelected\", "
                                      "\"id\"       :%1 }").arg(currentRoleSelected);

            emit cppCommand(message);
            chatServer->broadcastMessage(message);

            QJsonObject pageObj;
            pageObj.insert("menuID", "view_update_Page");
            pageObj.insert("roleName", "");
            pageObj.insert("all_device", 0);
            pageObj.insert("connect", 0);
            pageObj.insert("disconnect", 0);

            const QString pageMsg =
                QString::fromUtf8(QJsonDocument(pageObj).toJson(QJsonDocument::Compact));

            emit cppCommand(pageMsg);
            chatServer->broadcastMessage(pageMsg);
        }

        /*
     * Notify frontend that this role is invisible/removed.
     * Frontend should remove the role element if visible == false / 0.
     */
        sendAllRoleToQml(removeRoleId);

        /*
     * Remove role from internal list after UI notification.
     */
        role_list.removeAll(targetRole);

        emit deleteRoleSignal(removeRoleId);

        /*
     * Optional:
     * If role objects are heap allocated and no other owner deletes them,
     * you should delete it to prevent memory leak.
     *
     * Use only if role is not QObject with parent ownership.
     */
        // delete targetRole;

        // writeXMLConfigFile();
    }
    else if (getCommand == "selectedRole")
    {
        // system("systemctl stop iComSerialController1.service");
        // system("systemctl stop iComSerialController2.service");
        testDataLoggerTimer->stop();
        if (currentRoleSelected != QJsonValue(command["id"]).toInt())
        {
            Q_FOREACH(transmitter *_tx, view_transmitter_list)
            {
                if (_tx->socketClient->isConnected)
                {
                    _tx->socketClient->isConnected = false;
                    _tx->connectionStatus = false;
                    _tx->endLog = QDateTime::currentDateTime();
                    _tx->startLog = _tx->startConnect;
                    _tx->log_eventDuration = _tx->endLog.toSecsSinceEpoch() - _tx->startLog.toSecsSinceEpoch();
                    qDebug() << "selectedRole myDatabase->insertDataLogger";
                    // myDatabase->insertDataLogger(_tx->txIndex,_tx->fwdPowerWatt,_tx->fwdPowerDB,_tx->maxFwdPowerWatt,_tx->rwdPowerWatt,_tx->rwdPowerDB,_tx->vswr,_tx->connectionStatus,_tx->stationName,_tx->frequency,_tx->log_eventDuration,_tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),_tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                    _tx->socketClient->m_webSocket.close();
                }
                if (_tx->visible)
                {
                    _tx->visible=false;
                    sendAllTransmitterInfoToQml(_tx->txIndex);
                    _tx->visible=true;
                }
            }
            currentRoleSelected = QJsonValue(command["id"]).toInt();
            emit updateRoleSelectionSignal(currentRoleSelected);
        }
        view_transmitter_list.clear();
        Q_FOREACH(role *_role, role_list)
        {
            if (currentRoleSelected == _role->id)
            {
                if (_role->id == currentRoleSelected){
                    tx_list.clear();
                    tx_list = _role->tx_list;
                    if (_role->rs232Id1)
                    {
                        // system("systemctl restart iComSerialController1.service");
                    }
                    else {
                        // system("systemctl stop iComSerialController1.service");
                    }

                    if (_role->rs232Id2)
                    {
                        // system("systemctl restart iComSerialController2.service");
                    }
                    else {
                        // system("systemctl stop iComSerialController2.service");
                    }
                    QString message = QString("{"
                                              "\"menuID\"   :\"currentRoleSelected\", "
                                              "\"id\"       :%1 }").arg(currentRoleSelected);
                    emit cppCommand(message);
                }
                break;
            }
        }


        if (tx_list.size() > 0)
        {
            Q_FOREACH(int txId, tx_list)
            {
                Q_FOREACH(transmitter *tx, all_transmitter_list)
                {
                    if ((txId != 0) & (txId == tx->txIndex))
                    {
                        tx->visible = true;
                        view_transmitter_list.append(tx);
                        qDebug() << "selectedRole ID" << currentRoleSelected << txId << tx->stationName << view_transmitter_list.size();
                        sendAllTransmitterInfoToQml(txId);
                    }
                }
            }
        }
        // writeXMLConfigFile();

        testDataLoggerTimer->start(500);
    }
    else if (getCommand == ("updateLocalNetwork"))
    {
        // รองรับทั้ง network page เดิมและหน้า Wi‑Fi ที่ส่ง menuID เดียวกันมา
        quint8 dhcpmethod = QString(QJsonValue(command["dhcpmethod"]).toString()).contains("true");
        QString ipaddress = QJsonValue(command["ipaddress"]).toString();
        QString subnet = QJsonValue(command["subnet"]).toString();
        QString gateway = QJsonValue(command["gateway"]).toString();
        QString pridns = QJsonValue(command["pridns"]).toString();
        QString secdns = QJsonValue(command["secdns"]).toString();
        QString phyNetworkName = QJsonValue(command["phyNetworkName"]).toString();

        qDebug() << dhcpmethod << ipaddress << subnet << gateway << pridns << secdns << " phyNetworkName:" << phyNetworkName;
        qDebug() << "updateLocalNetwork::" << qmlJson;

        if (phyNetworkName == "wlan0") {
            if (!hasWifiFeature()) {
                qWarning() << "updateLocalNetwork wlan0 ignored: WiFi disabled by build";
                return;
            }

            // ฝั่ง Wi‑FiManager ใช้ menuID configureWifi โดยตรง
            QJsonObject obj;
            obj.insert("menuID", "configureWifi");
            obj.insert("ipaddress", ipaddress);
            obj.insert("subnet", subnet);
            obj.insert("gateway", gateway.isEmpty() ? "0.0.0.0" : gateway);
            obj.insert("pridns", pridns.isEmpty() ? "0.0.0.0" : pridns);
            obj.insert("secdns", secdns.isEmpty() ? "0.0.0.0" : secdns);
            obj.insert("phyNetworkName", phyNetworkName);
            const QString message = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));

            // ส่งให้ Wi‑FiManager ถ้ามี service ทำงานอยู่
            if (!sendToWiFiManager(message)) {
                // fallback: ใช้ logic เดิมในแอป ถ้า service ยังไม่พร้อม
                updateNetwork(dhcpmethod, ipaddress, subnet, gateway, pridns, secdns, phyNetworkName);
            }
        }
        else {
            // network ทั่วไปยังใช้ flow เดิมของโปรแกรม
            updateNetwork(dhcpmethod, ipaddress, subnet, gateway, pridns, secdns, phyNetworkName.isEmpty() ? "eth0" : phyNetworkName);
        }
    }
    else if (getCommand == ("updateLocalNetworkHotspot"))
    {
        if (!hasWifiFeature()) {
            qWarning() << "updateLocalNetworkHotspot ignored: WiFi/Hotspot disabled by build";
            return;
        }

        quint8 dhcpmethod =  QString(QJsonValue(command["dhcpmethod"]).toString()).contains("true");
        QString ipaddress =  QJsonValue(command["ipaddress"]).toString();
        QString subnet =  QJsonValue(command["subnet"]).toString();
        QString gateway =  QJsonValue(command["gateway"]).toString();
        QString pridns =  QJsonValue(command["pridns"]).toString();
        QString secdns =  QJsonValue(command["secdns"]).toString();
        QString ssid =  QJsonValue(command["ssid"]).toString();
        QString password =  QJsonValue(command["password"]).toString();
        QString phyNetworkName = QJsonValue(command["phyNetworkName"]).toString();
        qDebug() << dhcpmethod << ipaddress << subnet << gateway << ssid << password << " phyNetworkName:" << phyNetworkName;
        qDebug() << "updateLocalNetworkHotspot::" << qmlJson;

        QJsonDocument jsonDoc;
        QJsonObject Param;
        Param.insert("menuID", "configureHotspot");
        Param.insert("ipaddress", ipaddress);
        Param.insert("subnet", subnet);
        Param.insert("gateway", gateway.isEmpty() ? "0.0.0.0" : gateway);
        Param.insert("ssid", ssid);
        Param.insert("pwd", password);
        pwdHotspot = password;
        jsonDoc.setObject(Param);
        QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        sendToHotspotManager(message);
        updateNetwork(dhcpmethod, ipaddress, subnet, gateway.isEmpty() ? "0.0.0.0" : gateway, pridns.isEmpty()   ? "0.0.0.0" : pridns, secdns.isEmpty()   ? "0.0.0.0" : secdns, phyNetworkName);

        jsonDoc = QJsonDocument();
        Param = QJsonObject();
        message = "";
        Param.insert("menuID", "ssidNameHotspot");
        Param.insert("ssid", ssid);
        jsonDoc.setObject(Param);
        message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        emit cppCommand(message);
    }
    else if (getCommand == ("updateLocalNetworkWifi"))
    {
        if (!hasWifiFeature()) {
            qWarning() << "updateLocalNetworkWifi ignored: WiFi disabled by build";
            return;
        }

        quint8 dhcpmethod = QString(QJsonValue(command["dhcpmethod"]).toString()).contains("true");
        QString ipaddress = QJsonValue(command["ipaddress"]).toString();
        QString subnet = QJsonValue(command["subnet"]).toString();
        QString gateway = QJsonValue(command["gateway"]).toString();
        QString pridns = QJsonValue(command["pridns"]).toString();
        QString secdns = QJsonValue(command["secdns"]).toString();
        QString phyNetworkName = QJsonValue(command["phyNetworkName"]).toString();
        qDebug() << dhcpmethod << ipaddress << subnet << gateway << pridns << secdns << " phyNetworkName:" << phyNetworkName;
        qDebug() << "updateLocalNetworkWifi::" << qmlJson;

        QJsonObject obj;
        obj.insert("menuID", "configureWifi");
        obj.insert("ipaddress", ipaddress);
        obj.insert("subnet", subnet);
        obj.insert("gateway", gateway.isEmpty() ? "0.0.0.0" : gateway);
        obj.insert("pridns", pridns.isEmpty() ? "0.0.0.0" : pridns);
        obj.insert("secdns", secdns.isEmpty() ? "0.0.0.0" : secdns);
        obj.insert("phyNetworkName", phyNetworkName.isEmpty() ? "wlan0" : phyNetworkName);
        const QString message = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));

        if (!sendToWiFiManager(message)) {
            updateNetwork(dhcpmethod, ipaddress, subnet, gateway, pridns, secdns, phyNetworkName.isEmpty() ? "wlan0" : phyNetworkName);
        }
    }
    else if (getCommand == ("getNetworkInfo"))
    {
        quint8 dhcpmethodInt;
        if (eth0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns,"",eth0.macAddress,"eth0");
        qDebug() << "getNetworkInfo eth0";
        dhcpmethodInt = 0;


        if (hasWifiFeature()) {
            if (wlan0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
            updateNetworkInfo(dhcpmethodInt,wlan0.ipaddress,wlan0.subnet,wlan0.gateway,wlan0.pridns,wlan0.secdns,"",wlan0.macAddress,"wlan0");
            qDebug() << "getNetworkInfo wlan0";

            if (Hotspot.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
            updateNetworkInfo(dhcpmethodInt,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns,"",Hotspot.macAddress,"Hotspot");
            qDebug() << "getNetworkInfo Hotspot";
        }
    }
    else if (getCommand == ("CalibrationEdit.ApplyCal"))
    {
        int transmitterID =  QJsonValue(command["transmitterID"]).toInt();
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if ((transmitterID == tx->txIndex) & (tx->socketClient->isConnected))
            {
                tx->socketClient->m_webSocket.sendTextMessage(qmlJson);
            }
        }
    }
    else if(getCommand == ("shutdown"))
    {
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (tx->socketClient->isConnected)
            {
                tx->socketClient->isConnected = false;
                tx->connectionStatus = false;
                tx->endLog = QDateTime::currentDateTime();
                tx->startLog = tx->startConnect;
                tx->log_eventDuration = tx->endLog.toSecsSinceEpoch() - tx->startLog.toSecsSinceEpoch();
                qDebug() << "shutdown myDatabase->insertDataLogger";
                // myDatabase->insertDataLogger(tx->txIndex,tx->fwdPowerWatt,tx->fwdPowerDB,tx->maxFwdPowerWatt,tx->rwdPowerWatt,tx->rwdPowerDB,tx->vswr,tx->connectionStatus,tx->stationName,tx->frequency,tx->log_eventDuration,tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                tx->socketClient->m_webSocket.close();
            }
        }
        QThread::sleep(1);
        system("shutdown --poweroff 0");
        exit(0);
    }
    else if(getCommand == ("restart"))
    {
        Q_FOREACH(transmitter *tx, view_transmitter_list)
        {
            if (tx->socketClient->isConnected)
            {
                tx->socketClient->isConnected = false;
                tx->connectionStatus = false;
                tx->endLog = QDateTime::currentDateTime();
                tx->startLog = tx->startConnect;
                tx->log_eventDuration = tx->endLog.toSecsSinceEpoch() - tx->startLog.toSecsSinceEpoch();
                qDebug() << "restart myDatabase->insertDataLogger";
                // myDatabase->insertDataLogger(tx->txIndex,tx->fwdPowerWatt,tx->fwdPowerDB,tx->maxFwdPowerWatt,tx->rwdPowerWatt,tx->rwdPowerDB,tx->vswr,tx->connectionStatus,tx->stationName,tx->frequency,tx->log_eventDuration,tx->startLog.toString("yyyy-MM-dd hh:mm:ss"),tx->endLog.toString("yyyy-MM-dd hh:mm:ss"));
                tx->socketClient->m_webSocket.close();
            }
        }
        QThread::sleep(1);
        system("shutdown --reboot 0");
        exit(0);
    }
    else if(getCommand == ("displayCmd")){
        displayOn = QJsonValue(command["on"]).toString() == "true";
        if (displayOn) onDisplay();
        else offDisplay();
    }
    else if(getCommand == ("deleteAll")){
        // myDatabase->getDataloggerCount();
    }
    else if(getCommand == ("ScreenBlank")){
        // myDatabase->getDataloggerCount();
        qDebug() << "ScreenBlank" << qmlJson;
        int i = command["ScreenBlank"].toInt();
        myDatabase->updateScreenBlank(i);
    }
    else if(getCommand == ("Logout")){
        // myDatabase->getDataloggerCount();
        qDebug() << "Logout" << qmlJson;
        int i = command["Logout"].toInt();
        myDatabase->updateLogoutTimer(i);
    }
    else if(getCommand == ("wifiFound")){
        if (!hasWifiFeature()) {
            qWarning() << "wifiFound ignored: WiFi disabled by build";
            return;
        }
        // qDebug() << "C++ wifiFound::" << qmlJson;
        emit cppCommand(qmlJson);
    }
    else if(getCommand == ("hotspotFound")){
        if (!hasWifiFeature()) {
            qWarning() << "hotspotFound ignored: WiFi/Hotspot disabled by build";
            return;
        }
        qDebug() << "C++ hotspotFound::" << qmlJson;
        emit cppCommand(qmlJson);
    }
    else if ((getCommand == "selectNetwork") || (getCommand == "clearScan") || (getCommand == "disconnectwifi") || (getCommand == "forgotwifi") || (getCommand == "wifiToggle") || (getCommand == "getWiFiPage")){
        if (!hasWifiFeature()) {
            qWarning() << "WiFi command ignored: WiFi disabled by build:" << getCommand;
            return;
        }
        sendToWiFiManager(qmlJson);
        emit cppCommand(qmlJson);
        // qDebug() << "C++ WiFi getCommand" << qmlJson;
    }
    else if(getCommand == ("ssidName")){
        if (!hasWifiFeature()) {
            qWarning() << "ssidName ignored: WiFi/Hotspot disabled by build";
            return;
        }
        qDebug() << "C++ ssidName::" << qmlJson;
        currentSsidName = QJsonValue(command["ssidName"]).toString();
        int select;
        if(currentSsidName == "Hotspot")
            select = 3;
        else
            select = 3;
        emit updateNetworkSelectionSignal(select, currentSsidName);
        networkSelectionSlot(select, currentSsidName);
        systemAndNetwork->currentSsidName = currentSsidName;
    }
    else if((getCommand == "onwifi")){
        if (!hasWifiFeature()) {
            qWarning() << "onwifi ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // ไม่ toggle state ใน QML ทันที ให้รอ backend ตอบกลับด้วย onWiFi/offWiFi
        qDebug() << "onwifi qmlJson:" << qmlJson;
        sendToWiFiManager(qmlJson);
    }
    else if((getCommand == "offwifi")){
        if (!hasWifiFeature()) {
            qWarning() << "offwifi ignored: WiFi/Hotspot disabled by build";
            return;
        }
        qDebug() << "offwifi qmlJson:" << qmlJson;
        sendToWiFiManager(qmlJson);
        emitClearWifiScanToQml();
    }
    else if(getCommand == "offHotspot"){
        if (!hasWifiFeature()) {
            qWarning() << "offHotspot ignored: WiFi/Hotspot disabled by build";
            return;
        }
        sendToHotspotManager(qmlJson);
        QJsonObject obj;
        obj.insert("menuID", "offwifi");
        QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        sendToWiFiManager(msg);
        emitClearWifiScanToQml();
    }
    else if(getCommand == "onHotspot"){
        if (!hasWifiFeature()) {
            qWarning() << "onHotspot ignored: WiFi/Hotspot disabled by build";
            return;
        }
        sendToHotspotManager(qmlJson);
        QJsonObject obj;
        obj.insert("menuID", "offwifi");
        QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        sendToWiFiManager(msg);
        emitClearWifiScanToQml();
    }
    else if(getCommand == "offhotspot"){
        if (!hasWifiFeature()) {
            qWarning() << "offhotspot ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // qDebug() << "offhotspot" << qmlJson;
        cppCommand(qmlJson);
        // QJsonObject obj;
        // obj.insert("menuID", "offwifi");
        // QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        // sendToWiFiManager(msg);
        // emitClearWifiScanToQml();
    }
    else if(getCommand == "onhotspot"){
        if (!hasWifiFeature()) {
            qWarning() << "onhotspot ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // qDebug() << "onhotspot" << qmlJson;
        cppCommand(qmlJson);
        // QJsonObject obj;
        // obj.insert("menuID", "offwifi");
        // QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        // sendToWiFiManager(msg);
        // emitClearWifiScanToQml();
    }
    else if(getCommand == "onWiFi"){
        if (!hasWifiFeature()) {
            qWarning() << "onWiFi ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // emitClearWifiScanToQml();
        cppCommand(qmlJson);
        // QJsonObject obj;
        // obj.insert("menuID", "offHotspot");
        // QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        // sendToHotspotManager(msg);
    }
    else if(getCommand == "offWiFi"){
        if (!hasWifiFeature()) {
            qWarning() << "offWiFi ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // emitClearWifiScanToQml();
        cppCommand(qmlJson);
        // QJsonObject obj;
        // obj.insert("menuID", "offHotspot");
        // QString msg = QString::fromUtf8(QJsonDocument(obj).toJson(QJsonDocument::Compact));
        // sendToHotspotManager(msg);
    }
    else if(getCommand == "ChangePassword"){

        QString oldPassword = QJsonValue(command["oldPassword"]).toString();
        QString newPassword = QJsonValue(command["newPassword"]).toString();
        pwdMonitor = newPassword;
        qDebug() << "ChangePassword oldPassword" << oldPassword
                 << " newPassword" << newPassword;
        myDatabase->updatePwdMonitor(newPassword);
    }
    else if(getCommand == "HotspotManagerSocketClients"){
        if (!hasWifiFeature()) {
            qWarning() << "HotspotManagerSocketClients ignored: WiFi/Hotspot disabled by build";
            return;
        }
        // system("systemctl stop HotspotManager.service");
        systemAndNetwork->getAddress("eth0");

        QString mac = systemAndNetwork->netWorkCardMac;
        QString last4hex = QString(mac).remove(':').right(4);  // "1534"
        ssidNameHotspot = "iView"+last4hex;
        QJsonDocument jsonDoc;
        QJsonObject Param;
        Param.insert("menuID", "ssidNameHotspot");
        Param.insert("ssid", ssidNameHotspot);
        jsonDoc.setObject(Param);
        QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
        emit updateNetworkSignal(3,"Hotspot",Hotspot.dhcpmethod,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns);
        qDebug() << "HotspotManagerSocketClients ssidNameHotspot:" << message;
        sendToHotspotManager(message);
        emit cppCommand(message);
    }
    else if(getCommand == "setLocation"){
        qDebug() << "cpp qml manage updateNTPServer:" << qmlJson;
        QString loc = command["location"].toString();
        setLocation(loc);
        QString message = QString("{\"menuID\":\"system\", \"SwVersion\":\"%1\", \"HwVersion\":\"%2\", \"dateTimeMethod\":\"%3\", \"ntpServer\":\"%4\", \"location\":\"%5\"}")
                              .arg(SwVersion).arg(HwVersion).arg(1).arg(ntpServer).arg(timeLocation);
        chatServer->broadcastMessage(message);
    }
    else if(getCommand == "updateNTPServer"){
        qDebug() << "cpp qml manage updateNTPServer:" << qmlJson;
        QString ntpIp = command["ntpServer"].toString();
        updateNTPServer(ntpIp);
        QString message = QString("{\"menuID\":\"system\", \"SwVersion\":\"%1\", \"HwVersion\":\"%2\", \"dateTimeMethod\":\"%3\", \"ntpServer\":\"%4\", \"location\":\"%5\"}")
                              .arg(SwVersion).arg(HwVersion).arg(1).arg(ntpServer).arg(timeLocation);
        chatServer->broadcastMessage(message);
    }
    else {
        qDebug() << "main else " << qmlJson;
    }
}
void MainWindow::offDisplay()
{
    qDebug() << "offDisplay";
    BacklightDisplay->setValue(0);
    // BacklightDisplay->setGpio();
}
void MainWindow::onDisplay()
{
    qDebug() << "onDisplay";
    BacklightDisplay->setValue(1);
    // BacklightDisplay->resetGpio();
}

void MainWindow::turnoffBackLight(bool val)
{
    displayOn = (!val);
    if (displayOn) onDisplay();
    else offDisplay();
}

void MainWindow::updateNetwork(quint8 DHCP, QString LocalAddress, QString Netmask, QString Gateway, QString DNS1, QString DNS2,QString phyNetworkName){
    QString strDhcpMethod = "off";
    if (DHCP) strDhcpMethod = "on";

    if (DHCP)
    {
        systemAndNetwork->setDHCPIpAddr3(phyNetworkName);
    }
    else{
        if(phyNetworkName == "Hotspot")
            ;
        // systemAndNetwork->setStaticIpAddr3(LocalAddress,Netmask,Gateway,DNS1,DNS2,"wlan0");
        else if (phyNetworkName == "eth0")
            systemAndNetwork->setStaticIpAddr3(LocalAddress,Netmask,Gateway,DNS1,DNS2,phyNetworkName);
        else if (phyNetworkName == "wlan0")
            systemAndNetwork->setStaticIpAddr3(LocalAddress,Netmask,Gateway,DNS1,DNS2,phyNetworkName);
    }

    if(phyNetworkName == "eth0")
    {
        qDebug() << "updateNetwork eth0";
        eth0.dhcpmethod = strDhcpMethod;
        eth0.ipaddress = LocalAddress;
        eth0.subnet = Netmask;
        eth0.gateway = Gateway;
        eth0.pridns = DNS1;
        eth0.secdns = DNS2;
        quint8 dhcpmethodInt;
        if (eth0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns,"",eth0.macAddress,"eth0");
        emit updateNetworkSignal(1,"eth0",eth0.dhcpmethod,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns);
    }
    else if(phyNetworkName == "wlan0"){
        qDebug() << "updateNetwork wlan0";
        wlan0.dhcpmethod = strDhcpMethod;
        wlan0.ipaddress = LocalAddress;
        wlan0.subnet = Netmask;
        wlan0.gateway = Gateway;
        wlan0.pridns = DNS1;
        wlan0.secdns = DNS2;
        quint8 dhcpmethodInt;
        if (wlan0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,wlan0.ipaddress,wlan0.subnet,wlan0.gateway,wlan0.pridns,wlan0.secdns,"",wlan0.macAddress,"wlan0");
        emit updateNetworkSignal(2,"wlan0",wlan0.dhcpmethod,wlan0.ipaddress,wlan0.subnet,wlan0.gateway,wlan0.pridns,wlan0.secdns);
    }
    else if(phyNetworkName == "Hotspot"){
        qDebug() << "updateNetwork Hotspot";
        Hotspot.dhcpmethod = strDhcpMethod;
        Hotspot.ipaddress = LocalAddress;
        Hotspot.subnet = Netmask;
        Hotspot.gateway = Gateway;
        Hotspot.pridns = DNS1;
        Hotspot.secdns = DNS2;
        quint8 dhcpmethodInt;
        if (Hotspot.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
        updateNetworkInfo(dhcpmethodInt,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns,"",Hotspot.macAddress,"Hotspot");
        emit updateNetworkSignal(3,"Hotspot",Hotspot.dhcpmethod,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns);
    }
    // writeXMLConfigFile();
}

void MainWindow::updateNewAddress()
{
    if (eth0.dhcpmethod == "on"){
        eth0.ipaddress = systemAndNetwork->netWorkCardAddr;
        eth0.subnet = systemAndNetwork->netWorkCardMask;
        eth0.gateway = systemAndNetwork->netWorkCardGW;
        eth0.pridns = systemAndNetwork->netWorkCardDNS;
    }
    eth0.macAddress  = systemAndNetwork->netWorkCardMac;
    quint8 dhcpmethodInt;
    if (eth0.dhcpmethod.contains("on")) dhcpmethodInt = 1; else dhcpmethodInt = 0;
    updateNetworkInfo(dhcpmethodInt,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns,"",eth0.macAddress,"eth0");
    emit updateNetworkSignal(1,"eth0",eth0.dhcpmethod,eth0.ipaddress,eth0.subnet,eth0.gateway,eth0.pridns,eth0.secdns);
}

void MainWindow::restartnetwork()
{
    systemAndNetwork->resetNetwork2();
}

void MainWindow::readXMLConfigFile()
{
    QFile inFile(XMLFILECONFIG);
    if (!inFile.open(QIODevice::ReadOnly | QIODevice::Text))
    {

    }
    QXmlStreamReader xmlReader(&inFile);
    while (xmlReader.readNextStartElement())
    {
        if (xmlReader.name() == "RFPowerMonitor")
        {
            while (xmlReader.readNextStartElement())
            {
                if (xmlReader.name() == "roleIdSelected")
                    currentRoleSelected = xmlReader.readElementText().toInt();

                else if (xmlReader.name() == "TransmitterList")
                {
                    while (xmlReader.readNextStartElement())        // eq(n)
                    {
                        if (xmlReader.name() == "txElement")
                        {
                            transmitter *tx;
                            tx = new transmitter;
                            tx->socketClient = new SocketClient;
                            connect(tx->socketClient,SIGNAL(TextMessageReceived(QString ,int , QString ))
                                    ,this,SLOT(TextMessageReceived(QString, int, QString)));
                            connect(tx->socketClient,SIGNAL(closed(int , QString ))
                                    ,this,SLOT(socketClientClosed(int, QString)));
                            while (xmlReader.readNextStartElement())
                            {
                                if (xmlReader.name() == "txIndex") tx->txIndex = xmlReader.readElementText().toInt();
                                else if (xmlReader.name() == "maxFwdPowerWatt") tx->maxFwdPowerWatt = xmlReader.readElementText().toInt();
                                else if (xmlReader.name() == "stationName") tx->stationName = xmlReader.readElementText();
                                else if (xmlReader.name() == "frequency") tx->frequency = xmlReader.readElementText().toInt();
                                else if (xmlReader.name() == "ipAddress") tx->ipAddress = xmlReader.readElementText();
                                else if (xmlReader.name() == "receive_enable") {tx->receive_enable = xmlReader.readElementText().toInt(); qDebug() << "receive_enable:" << tx->receive_enable;}
                                else if (xmlReader.name() == "receive_ipaddress") {tx->receive_ipaddress = xmlReader.readElementText(); qDebug() << "receive_ipaddress:" << tx->receive_ipaddress;}
                                else if (xmlReader.name() == "oid") {tx->oid = xmlReader.readElementText().toInt(); qDebug() << "oid:" << tx->oid;}
                            }
                            all_transmitter_list.append(tx);
                        }
                    }
                    qDebug() << "all_transmitter_list.size" << all_transmitter_list.size()
                             << " only test value:" << all_transmitter_list;
                }
                else if (xmlReader.name() == "RoleList")
                {
                    while (xmlReader.readNextStartElement())        // eq(n)
                    {
                        if (xmlReader.name() == "roleElement")
                        {
                            role *newrole;
                            newrole = new role;
                            while (xmlReader.readNextStartElement())
                            {
                                if (xmlReader.name() == "id") newrole->id = xmlReader.readElementText().toInt();
                                else if (xmlReader.name() == "rolename") {
                                    newrole->name = xmlReader.readElementText();
                                    qDebug() << "newrole->name" << newrole->name;
                                }
                                else if (xmlReader.name() == "txID1") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID2") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID3") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID4") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID5") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID6") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID7") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID8") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID9") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID10") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID11") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID12") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID13") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID14") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID15") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "txID16") newrole->tx_list.append(xmlReader.readElementText().toInt());
                                else if (xmlReader.name() == "rs232Id1") newrole->rs232Id1 = (xmlReader.readElementText().toInt()) == 1;
                                else if (xmlReader.name() == "rs232Id2") newrole->rs232Id2 = (xmlReader.readElementText().toInt()) == 1;
                            }
                            role_list.append(newrole);
                            if (currentRoleSelected == newrole->id)
                            {
                                tx_list = newrole->tx_list;
                                if (newrole->rs232Id1)
                                {
                                    // system("systemctl restart iComSerialController1.service");
                                }
                                else {
                                    // system("systemctl stop iComSerialController1.service");
                                }

                                if (newrole->rs232Id2)
                                {
                                    // system("systemctl restart iComSerialController2.service");
                                }
                                else {
                                    // system("systemctl stop iComSerialController2.service");
                                }
                            }
                            // qDebug() << "role_list tx_list" << role_list.size() << tx_list.size();
                        }
                    }
                }
                else if (xmlReader.name() == "SerialRadio")
                {
                    while (xmlReader.readNextStartElement())        // eq(n)
                    {
                        if (xmlReader.name() == "ttyTHS1")
                        {
                            SerialRadio_ttyTHS1_ID = xmlReader.readElementText().toInt();

                            // qDebug() << "SerialRadio_ttyTHS1_ID" << SerialRadio_ttyTHS1_ID;
                        }
                        else if (xmlReader.name() == "ttyTHS2")
                        {
                            SerialRadio_ttyTHS2_ID = xmlReader.readElementText().toInt();
                            // qDebug() << "SerialRadio_ttyTHS2_ID" << SerialRadio_ttyTHS2_ID;
                        }
                    }
                }
                else if (xmlReader.name() == "Network")
                {
                    qDebug() << "xmlReader.name() == Network";
                    while (xmlReader.readNextStartElement())        // eq(n)
                    {
                        if (xmlReader.name() == "eth0")
                        {
                            while (xmlReader.readNextStartElement())
                            {
                                if (xmlReader.name() == "dhcpmethod")       eth0.dhcpmethod = xmlReader.readElementText();
                                else if (xmlReader.name() == "ipaddress")   eth0.ipaddress  = xmlReader.readElementText();
                                else if (xmlReader.name() == "subnet")      eth0.subnet     = xmlReader.readElementText();
                                else if (xmlReader.name() == "gateway")     eth0.gateway    = xmlReader.readElementText();
                                else if (xmlReader.name() == "pridns")      eth0.pridns     = xmlReader.readElementText();
                                else if (xmlReader.name() == "secdns")      eth0.secdns     = xmlReader.readElementText();
                            }

                        }
                    }
                }
                else if (xmlReader.name() == "System")
                {
                    qDebug() << "xmlReader.name() == System";
                    while (xmlReader.readNextStartElement())        // eq(n)
                    {
                        if (xmlReader.name() == "DateTime")
                        {
                            while (xmlReader.readNextStartElement())
                            {
                                if (xmlReader.name() == "ntp")       ntp = (xmlReader.readElementText() != 0);
                                else if (xmlReader.name() == "ntpServer")   ntpServer  = xmlReader.readElementText();
                                else if (xmlReader.name() == "timeLocation")      timeLocation     = xmlReader.readElementText();
                            }

                        }
                    }
                }
            }
        }

    }
    inFile.close();

    if (tx_list.size() > 0)
    {
        Q_FOREACH(int txId, tx_list)
        {
            Q_FOREACH(transmitter *tx, all_transmitter_list)
            {
                if ((txId != 0) & (txId == tx->txIndex))
                {
                    transmitter *newTx;
                    newTx = tx;
                    view_transmitter_list.append(newTx);
                }
            }
        }

    }
}

void MainWindow::writeXMLConfigFile()
{
    QFile output(XMLFILECONFIG);
    if (!output.open(QIODevice::WriteOnly | QIODevice::Text))
    {

    }
    QXmlStreamWriter stream(&output);

    stream.setAutoFormatting(true);
    stream.writeStartDocument();

    stream.writeStartElement("RFPowerMonitor");
    {
        qDebug() << "currentRoleSelected" << currentRoleSelected;
        stream.writeTextElement("roleIdSelected", QString::number(currentRoleSelected));
        stream.writeStartElement("TransmitterList");
        {
            Q_FOREACH(transmitter *tx, all_transmitter_list)
            {
                qDebug() << "tx->txIndex" << tx->txIndex;
                if (tx->visible)
                {
                    stream.writeStartElement("txElement");
                    {
                        stream.writeTextElement("txIndex", QString::number(tx->txIndex));
                        stream.writeTextElement("maxFwdPowerWatt", QString::number(tx->maxFwdPowerWatt));
                        stream.writeTextElement("stationName", tx->stationName);
                        stream.writeTextElement("frequency", QString::number(tx->frequency));
                        stream.writeTextElement("ipAddress", tx->ipAddress);
                        stream.writeTextElement("receive_enable", QString::number(tx->receive_enable));
                        stream.writeTextElement("receive_ipaddress", tx->receive_ipaddress);
                        stream.writeTextElement("oid", QString::number(tx->oid));
                    }
                    stream.writeEndElement(); // txElement
                }
            }
        }
        stream.writeEndElement(); // TransmitterList

        stream.writeStartElement("RoleList");
        {
            Q_FOREACH(role *getRole, role_list)
            {
                if (getRole->visible)
                {
                    // qDebug() << "getRole->tx_list.at(0)" << getRole->tx_list.at(0)
                    //          << "getRole->tx_list.at(1)" << getRole->tx_list.at(1)
                    //          << "getRole->tx_list.at(2)" << getRole->tx_list.at(2)
                    //          << "getRole->tx_list.at(3)" << getRole->tx_list.at(3)
                    //          << "getRole->tx_list.at(4)" << getRole->tx_list.at(4)
                    //          << "getRole->tx_list.at(5)" << getRole->tx_list.at(5)
                    //          << "getRole->tx_list.at(6)" << getRole->tx_list.at(6)
                    //          << "getRole->tx_list.at(7)" << getRole->tx_list.at(7)
                    //          << "getRole->tx_list.at(8)" << getRole->tx_list.at(8)
                    //          << "getRole->tx_list.at(9)" << getRole->tx_list.at(9)
                    //          << "getRole->tx_list.at(10)" << getRole->tx_list.at(10)
                    //          << "getRole->tx_list.at(11)" << getRole->tx_list.at(11)
                    //          << "getRole->tx_list.at(12)" << getRole->tx_list.at(12)
                    //          << "getRole->tx_list.at(13)" << getRole->tx_list.at(13)
                    //          << "getRole->tx_list.at(14)" << getRole->tx_list.at(14)
                    //          << "getRole->tx_list.at(15)" << getRole->tx_list.at(15);
                    stream.writeStartElement("roleElement");
                    {
                        stream.writeTextElement("id", QString::number(getRole->id));
                        stream.writeTextElement("rolename", getRole->name);
                        for(int i=0;i<getRole->tx_list.size();i++){
                            stream.writeTextElement(QString("txID%1").arg(i+1), QString::number(getRole->tx_list.at(i)));
                        }
                        // stream.writeTextElement("txID1", QString::number(getRole->tx_list.at(0)));
                        // stream.writeTextElement("txID2", QString::number(getRole->tx_list.at(1)));
                        // stream.writeTextElement("txID3", QString::number(getRole->tx_list.at(2)));
                        // stream.writeTextElement("txID4", QString::number(getRole->tx_list.at(3)));
                        // stream.writeTextElement("txID5", QString::number(getRole->tx_list.at(4)));
                        // stream.writeTextElement("txID6", QString::number(getRole->tx_list.at(5)));
                        // stream.writeTextElement("txID7", QString::number(getRole->tx_list.at(6)));
                        // stream.writeTextElement("txID8", QString::number(getRole->tx_list.at(7)));
                        // stream.writeTextElement("txID9", QString::number(getRole->tx_list.at(8)));
                        // stream.writeTextElement("txID10", QString::number(getRole->tx_list.at(9)));
                        // stream.writeTextElement("txID11", QString::number(getRole->tx_list.at(10)));
                        // stream.writeTextElement("txID12", QString::number(getRole->tx_list.at(11)));
                        // stream.writeTextElement("txID13", QString::number(getRole->tx_list.at(12)));
                        // stream.writeTextElement("txID14", QString::number(getRole->tx_list.at(13)));
                        // stream.writeTextElement("txID15", QString::number(getRole->tx_list.at(14)));
                        // stream.writeTextElement("txID16", QString::number(getRole->tx_list.at(15)));
                        stream.writeTextElement("rs232Id1", QString::number(getRole->rs232Id1));
                        stream.writeTextElement("rs232Id2", QString::number(getRole->rs232Id2));
                    }
                    stream.writeEndElement(); // roleElement
                }
            }
        }
        stream.writeEndElement(); // RoleList

        stream.writeStartElement("SerialRadio");
        {
            stream.writeTextElement("ttyTHS1", QString::number(SerialRadio_ttyTHS1_ID));
            stream.writeTextElement("ttyTHS2", QString::number(SerialRadio_ttyTHS2_ID));
        }
        stream.writeEndElement(); // SerialRadio

        stream.writeStartElement("Network");
        {
            stream.writeStartElement("eth0");
            {
                stream.writeTextElement("dhcpmethod", eth0.dhcpmethod);
                stream.writeTextElement("ipaddress", eth0.ipaddress);
                stream.writeTextElement("subnet", eth0.subnet);
                stream.writeTextElement("gateway", eth0.gateway);
                stream.writeTextElement("pridns", eth0.pridns);
                stream.writeTextElement("secdns", eth0.secdns);
            }
            stream.writeEndElement(); // eth0
        }
        stream.writeEndElement(); // Network

        stream.writeStartElement("System");
        {
            stream.writeStartElement("DateTime");
            {
                stream.writeTextElement("ntp", QString::number(ntp));
                stream.writeTextElement("ntpServer", ntpServer);
                stream.writeTextElement("timeLocation", timeLocation);
            }
            stream.writeEndElement(); // DateTime
        }
        stream.writeEndElement(); // System
    }
    stream.writeEndElement(); // RFPowerMonitor

    stream.writeEndDocument();
    output.close();

    system("sync");
    // readXMLConfigFile();
}

QStringList MainWindow::findFile()
{
    QStringList listfilename;
    QString ss="/var/www/html/uploads/";
    const char *sss ; sss = ss.toStdString().c_str();
    QDir dir1("/var/www/html/uploads/");
    QString filepath;
    QString filename;
    QFileInfoList fi1List( dir1.entryInfoList( QDir::Files, QDir::Name) );
    foreach( const QFileInfo & fi1, fi1List ) {
        filepath = QString::fromUtf8(fi1.absoluteFilePath().toLocal8Bit());
        filename = QString::fromUtf8(fi1.fileName().toLocal8Bit());
        listfilename << filepath;
        qDebug() << filepath;// << filepath.toUtf8().toHex();
    }
    return listfilename;
}

void MainWindow::scanFileUpdate()
{
    QStringList fileupdate;
    fileupdate = findFile();
    if (fileupdate.size() > 0){
        if(foundfileupdate == false)
            updateFirmware();
    }
}

void MainWindow::updateFirmware()
{
    foundfileupdate = true;
    QStringList fileupdate;
    fileupdate = findFile();
    system("mkdir -p /tmp/update");
    if (fileupdate.size() > 0){
        //        updateScreenOnOff(true);
        qDebug() << "Start update";
        updateStatus = 1;
        QString sendMessage = QString("{\"menuID\":\"update\", \"updateStatus\":%1}").arg(updateStatus);
        emit cppCommand(sendMessage);
        QString commandCopyFile = "cp " + QString(fileupdate.at(0)) + " /tmp/update/update.tar";
        system(commandCopyFile.toStdString().c_str());
        system("tar -xf /tmp/update/update.tar -C /tmp/update/");
        system("sh /tmp/update/update.sh");
        //        system("rm -rf /tmp/update");
        //        system("rm -rf /var/www/html/uploads/*");
        updateStatus = 2;
        sendMessage = QString("{\"menuID\":\"update\", \"updateStatus\":%1}").arg(updateStatus);
        emit cppCommand(sendMessage);
        qDebug() << "Update complete";
        exit(0);
    }
    foundfileupdate = false;
}


void MainWindow::ApplyCal(quint8 radioID, QString message)
{
    int transmitterID =  radioID;
    Q_FOREACH(transmitter *tx, view_transmitter_list)
    {
        if ((transmitterID == tx->txIndex) & (tx->socketClient->isConnected))
        {
            tx->socketClient->m_webSocket.sendTextMessage(message);
        }
    }
}

// Set hardware clock from system time
void MainWindow::setHwclockFromSystem()
{
    system("sudo hwclock -s -f /dev/rtc1 > /dev/null 2>&1 &");
}

// Set system time from hardware clock
void MainWindow::setSystemFromHwclock()
{
    system("sudo hwclock -w -f /dev/rtc1 > /dev/null 2>&1 &");
    system("sudo hwclock -w -f /dev/rtc0 > /dev/null 2>&1 &");
}

void MainWindow::indexScreenBlank(int index){
    uint8_t time[12] = {1,2,3,4,5,10,15,20,30,60,255};
    QJsonDocument jsonDoc;
    QJsonObject Param;
    QString raw_datas;
    Param.insert("menuID", "ScreenBlank");
    Param.insert("ScreenBlank", index);
    Param.insert("time", time[index]);
    jsonDoc.setObject(Param);
    raw_datas = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    QString sendMessage = QString("{\"menuID\":\"ScreenBlank\", \"ScreenBlank\":%1, \"time\":%2}").arg(index).arg(time[index]);
    emit cppCommand(sendMessage);
    qDebug() << "raw_datas:" << raw_datas;
    qDebug() << "sendMessage:" << sendMessage;
    qDebug() << "slotindexScreenBlank:" << index;
}
