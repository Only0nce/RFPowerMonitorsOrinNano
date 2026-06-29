#include "MainWindow.h"

void MainWindow::turnOffWifiSlot(){
    sendToWiFiManager("{\"menuID\":\"offwifi\"}");
    emitClearWifiScanToQml();
}

void MainWindow::receiveLoop(){
    Q_FOREACH(transmitter *tm, all_transmitter_list)
    {
        QThread::msleep(200);
        if(tm->receive_enable == false)tm->count_receive = 0;

        if(tm->count_receive == 2){
            Q_FOREACH(OidCommand oids, oidList){
                if(oids.id == tm->oid){
                    qDebug() << "freq tm->oid" << tm->oid;
                    emit snmpget(tm->receive_ipaddress,"pubilc",oids.oidFrequency,50);
                }
            }
        }
        else if(tm->count_receive == 5){
            Q_FOREACH(OidCommand oids, oidList){
                if(oids.id == tm->oid){
                    qDebug() << "rssi tm->oid" << tm->oid;
                    emit snmpget(tm->receive_ipaddress,"pubilc",oids.oidRssi,50);
                }
            }
            tm->count_receive = 0;
        }
        tm->count_receive++;
        // if(oid.count_receive == 2){

        // }
        // else if(oid.count_receive == 5){

        // }
        // else if(oid.count_receive == 8){

        // }
        // oid.count_receive++;
    }
}

// mainwindow.cpp
void MainWindow::sendOidListCommand(int id)
{
    auto buildAndSend = [&](const OidCommand &oid) {
        QJsonObject Param;
        Param.insert("menuID",       "listOidCommand");
        Param.insert("id",           oid.id);
        Param.insert("name",         oid.name);
        Param.insert("hasRxRadio",   oid.hasRxRadio);
        Param.insert("ip",           oid.ip);
        Param.insert("oidFrequency", oid.oidFrequency);
        Param.insert("oidRssi",      oid.oidRssi);
        Param.insert("oidStatus",    oid.oidStatus);
        Param.insert("oidSqlLevel",  oid.oidSqlLevel);
        Param.insert("snmpCommunity", oid.snmpCommunity);
        Param.insert("snmpPort",      oid.snmpPort);
        Param.insert("pollInterval",  oid.pollInterval);
        Param.insert("visible",      oid.visible);

        QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact);
        qDebug() << "sendOidListCommand id::" << oid.id;
        emit cppCommand(message);
        chatServer->broadcastMessage(message);
    };

    Q_FOREACH (OidCommand oid, oidList) {
        qDebug() << "========== buildAndSend ==========";
        qDebug() << "oid.id           =" << oid.id;
        qDebug() << "oid.name         =" << oid.name;
        qDebug() << "oid.hasRxRadio   =" << oid.hasRxRadio;
        qDebug() << "oid.ip           =" << oid.ip;
        qDebug() << "oid.oidFrequency =" << oid.oidFrequency;
        qDebug() << "oid.oidRssi      =" << oid.oidRssi;
        qDebug() << "oid.oidStatus    =" << oid.oidStatus;
        qDebug() << "oid.oidSqlLevel  =" << oid.oidSqlLevel;
        qDebug() << "oid.snmpCommunity=" << oid.snmpCommunity;
        qDebug() << "oid.snmpPort     =" << oid.snmpPort;
        qDebug() << "oid.pollInterval =" << oid.pollInterval;
        qDebug() << "oid.visible      =" << oid.visible;

        if (id == 0) {
            buildAndSend(oid);
        } else if (id == oid.id) {
            buildAndSend(oid);
            break; // เจอตัวที่ต้องการแล้ว ไม่ต้องวนต่อ
        }
    }
}

void MainWindow::roleSlot(int id,
                          const QString &rolename,
                          const QList<int> &txIDs,
                          int rs232Id1,
                          int rs232Id2)
{
    // qDebug() << "[roleSlot]"
    //          << "id="         << id
    //          << "rolename="   << rolename
    //          << "txIDs="      << txIDs
    //          << "rs232Id1="   << rs232Id1
    //          << "rs232Id2="   << rs232Id2;

    role *newrole;
    newrole = new role;
    newrole->id = id;
    newrole->name = rolename;
    Q_FOREACH(int val, txIDs) {
        newrole->tx_list.append(val);
    }
    newrole->rs232Id1 = rs232Id1 == 1;
    newrole->rs232Id2 = rs232Id2 == 1;
    role_list.append(newrole);
    // qDebug() << " newrole:" << role_list.size();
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

    // qDebug() << "tx_list.size():" << tx_list.size();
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

    // newrole = nullptr;
}

void MainWindow::transmitterSlot(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid)
{
    // qDebug() << "[transmitterSlot]"
    //          << "txIndex="         << txIndex
    //          << "maxFwdPowerWatt=" << maxFwdPowerWatt
    //          << "stationName="     << stationName
    //          << "frequency="       << frequency
    //          << "ipAddress="       << ipAddress
    //          << "receive_enable="     << receive_enable
    //          << "receive_ipaddress="  << receive_ipaddress
    //          << "oid="             << oid;

    transmitter *tx;
    tx = new transmitter;
    tx->socketClient = new SocketClient;
    connect(tx->socketClient,SIGNAL(TextMessageReceived(QString ,int , QString ))
            ,this,SLOT(TextMessageReceived(QString, int, QString)));
    connect(tx->socketClient,SIGNAL(closed(int , QString ))
            ,this,SLOT(socketClientClosed(int, QString)));
    connect(this,SIGNAL(socketClientsendMessage(QString ))
            ,tx->socketClient,SLOT(sendMessageToSensor(QString)));
    connect(tx->socketClient,SIGNAL(connected(QString)),this,SLOT(connected(QString)));

    tx->txIndex = txIndex;
    tx->maxFwdPowerWatt = maxFwdPowerWatt;
    tx->alertPowerWatt = alertFwdPowerWatt;
    tx->warningPowerWatt = warningFwdPowerWatt;
    tx->stationName = stationName;
    tx->frequency = frequency;
    tx->ipAddress = ipAddress;
    tx->receive_enable = receive_enable;
    tx->receive_ipaddress = receive_ipaddress;
    tx->oid = oid;
    tx->alertRssi = alertRssi;
    tx->warningRssi = warningRssi;
    tx->interval = interval;
    tx->alertVSWR = alertVSWR;
    tx->warningVSWR = warningVSWR;
    all_transmitter_list.append(tx);
    // tx = nullptr;
}

void MainWindow::systemSettingsSlot(int ntps,
                                    const QString &ntpServers,
                                    const QString &timeLocations)
{
    // qDebug() << "[systemSettingsSlot]"
    //          << "ntp="          << ntps
    //          << "ntpServer="    << ntpServers
    //          << "timeLocation=" << timeLocations;

    ntp = ntps != 0;
    ntpServer  = ntpServers;
    timeLocation = timeLocations;
}

void MainWindow::serialRadioSlot(int ttyTHS1,
                                 int ttyTHS2)
{
    // qDebug() << "[serialRadioSlot]"
    //          << "ttyTHS1=" << ttyTHS1
    //          << "ttyTHS2=" << ttyTHS2;
        SerialRadio_ttyTHS1_ID = ttyTHS1;
        qDebug() << "SerialRadio_ttyTHS1_ID" << SerialRadio_ttyTHS1_ID;
        SerialRadio_ttyTHS2_ID = ttyTHS2;
        qDebug() << "SerialRadio_ttyTHS2_ID" << SerialRadio_ttyTHS2_ID;
}

void MainWindow::networkSlot(const QString &interfaceName,
                             const QString &dhcpmethod,
                             const QString &ipaddress,
                             const QString &subnet,
                             const QString &gateway,
                             const QString &pridns,
                             const QString &secdns)
{
    qDebug() << "[networkSlot]"
             << "interface=" << interfaceName
             << "dhcpmethod=" << dhcpmethod
             << "ipaddress="  << ipaddress
             << "subnet="     << subnet
             << "gateway="    << gateway
             << "pridns="     << pridns
             << "secdns="     << secdns;
    if(interfaceName == "eth0"){
        eth0.dhcpmethod = dhcpmethod;
        eth0.ipaddress  = ipaddress;
        eth0.subnet     = subnet;
        eth0.gateway    = gateway;
        eth0.pridns     = pridns;
        eth0.secdns     = secdns;
    }
    else if(interfaceName == "wlan0"){
        if(dhcpmethod == "manual"){
            wlan0.dhcpmethod = "off";
        }
        else if(dhcpmethod == "auto"){
            wlan0.dhcpmethod = "on";
        }
        else{
            wlan0.dhcpmethod = dhcpmethod;
        }
        wlan0.ipaddress  = ipaddress;
        wlan0.subnet     = subnet;
        wlan0.gateway    = gateway;
        wlan0.pridns     = pridns;
        wlan0.secdns     = secdns;
    }
    else if(interfaceName == "Hotspot"){
        if(dhcpmethod == "manual"){
            Hotspot.dhcpmethod = "off";
        }
        else if(dhcpmethod == "auto"){
            Hotspot.dhcpmethod = "on";
        }
        else{
            Hotspot.dhcpmethod = dhcpmethod;
        }
        Hotspot.ipaddress  = ipaddress;
        Hotspot.subnet     = subnet;
        Hotspot.gateway    = gateway;
        Hotspot.pridns     = pridns;
        Hotspot.secdns     = secdns;
    }

}

void MainWindow::roleSelectionSlot(int roleId){
    currentRoleSelected = roleId;
    // qDebug() << "currentRoleSelected" << currentRoleSelected;
}

void MainWindow::networkSelectionSlot(int select, QString name){
    currentNetworkSelected = select;
    currentSsidName = name;
    QJsonDocument jsonDoc;
    QJsonObject Param;
    Param.insert("menuID", "currentNetworkSelected");
    Param.insert("select", select);
    Param.insert("name", name);
    jsonDoc.setObject(Param);
    QString message = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    emit cppCommand(message);
}

void MainWindow::wifiAddressSlot(phyNetwork net){
    wlan0 = net;
    if(net.dhcpmethod == "manual"){
        wlan0.dhcpmethod = "off";
    }
    else if(net.dhcpmethod == "auto"){
        wlan0.dhcpmethod = "on";
    }
    else{
        wlan0.dhcpmethod = net.dhcpmethod;
    }
    emit insertNetworkSignal("wlan0",wlan0.dhcpmethod,wlan0.ipaddress,wlan0.subnet,wlan0.gateway,wlan0.pridns,wlan0.secdns);

    Hotspot.dhcpmethod = "off";
    Hotspot.ipaddress = "10.42.0.1";
    Hotspot.subnet = "255.255.255.0";
    Hotspot.gateway = "";
    Hotspot.pridns = "0.0.0.0";
    Hotspot.secdns = "0.0.0.0";
    emit insertNetworkSignal("Hotspot",Hotspot.dhcpmethod,Hotspot.ipaddress,Hotspot.subnet,Hotspot.gateway,Hotspot.pridns,Hotspot.secdns);
    qDebug() << "wlan0 dhcpmethod:" << wlan0.dhcpmethod << "gateway:" << wlan0.gateway << "ipaddress:" << wlan0.ipaddress << "macAddress:" << wlan0.macAddress
             << "pridns:" << wlan0.pridns << "secdns:" << wlan0.secdns << "subnet:" << wlan0.subnet;
}

void MainWindow::initNetwork(){
    // *WiFiManagerSocketClients,*HotspotManagerSocketClients
    QJsonDocument jsonDoc;
    QJsonObject Param;
    Param.insert("menuID", "initNetwork");
    jsonDoc.setObject(Param);
    QString message = QString::fromUtf8(QJsonDocument(Param).toJson(QJsonDocument::Compact));
    sendToWiFiManager(message);
}

void MainWindow::pwdMonitorSlot(QString pwd){
    qDebug() << "pwdMonitorSlot:" << pwd;
    pwdMonitor = pwd;
    QJsonDocument jsonDoc;
    QJsonObject Param;
    QString raw_datas;
    Param.insert("menuID", "pwdMonitor");
    Param.insert("pwdMonitor", pwdMonitor);
    jsonDoc.setObject(Param);
    raw_datas = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    emit cppCommand(raw_datas);
}

void MainWindow::logoutTimeSignal(int t){
    qDebug() << "logoutTimeSignal:" << t;
    logout = t;
    uint8_t time[12] = {1,2,3,4,5,10,15,20,30,60,255};
    QJsonDocument jsonDoc;
    QJsonObject Param;
    QString raw_datas;
    Param.insert("menuID", "Logout");
    Param.insert("Logout", logout);
    Param.insert("time", time[logout]);
    jsonDoc.setObject(Param);
    // raw_datas = QJsonDocument(Param).toJson(QJsonDocument::Compact).toStdString().c_str();
    QString sendMessage = QString("{\"menuID\":\"Logout\", \"Logout\":%1, \"time\":%2}").arg(logout).arg(time[logout]);
    emit cppCommand(sendMessage);
    // emit cppCommand(raw_datas);
}

QString MainWindow::getRoleNameById(int id) {
    qDebug() << "role_list size:" << role_list.size();
    for (role* r : role_list) {
        if (r && r->id == id) return r->name;
    }
    return QString("<unknown>");
}
