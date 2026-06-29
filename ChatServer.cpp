/****************************************************************************
  **
  ** Copyright (C) 2016 Kurt Pattyn <pattyn.kurt@gmail.com>.
  ** Contact: https://www.qt.io/licensing/
  **
  ** This file is part of the QtWebSockets module of the Qt Toolkit.
  **
  ** $QT_BEGIN_LICENSE:BSD$
  ** Commercial License Usage
  ** Licensees holding valid commercial Qt licenses may use this file in
  ** accordance with the commercial license agreement provided with the
  ** Software or, alternatively, in accordance with the terms contained in
  ** a written agreement between you and The Qt Company. For licensing terms
  ** and conditions see https://www.qt.io/terms-conditions. For further
  ** information use the contact form at https://www.qt.io/contact-us.
  **
  ** BSD License Usage
  ** Alternatively, you may use this file under the terms of the BSD license
  ** as follows:
  **
  ** "Redistribution and use in source and binary forms, with or without
  ** modification, are permitted provided that the following conditions are
  ** met:
  **   * Redistributions of source code must retain the above copyright
  **     notice, this list of conditions and the following disclaimer.
  **   * Redistributions in binary form must reproduce the above copyright
  **     notice, this list of conditions and the following disclaimer in
  **     the documentation and/or other materials provided with the
  **     distribution.
  **   * Neither the name of The Qt Company Ltd nor the names of its
  **     contributors may be used to endorse or promote products derived
  **     from this software without specific prior written permission.
  **
  **
  ** THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
  ** "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
  ** LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
  ** A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
  ** OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
  ** SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
  ** LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
  ** DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
  ** THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
  ** (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
  ** OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE."
  **
  ** $QT_END_LICENSE$
  **
  ****************************************************************************/
#include "ChatServer.h"
#include <QDateTime>

QT_USE_NAMESPACE

bool ChatServer::isSocketReady(QWebSocket *socket) const
{
    return (socket != Q_NULLPTR) && (socket->state() == QAbstractSocket::ConnectedState);
}

ChatServer::ChatServer(quint16 port, QObject *parent) :
    QObject(parent),
    m_pWebSocketServer(Q_NULLPTR),
    m_clients()
{
    m_pWebSocketServer = new QWebSocketServer(QStringLiteral("Chat Server"),
                                              QWebSocketServer::NonSecureMode,
                                              this);
    if (m_pWebSocketServer->listen(QHostAddress::Any, port))
    {
        qDebug() << "Chat Server listening on port" << port;
        connect(m_pWebSocketServer, &QWebSocketServer::newConnection,
                this, &ChatServer::onNewConnection);
    }
    connect(this,SIGNAL(newCommand(QString,QString)),this,SLOT(sentToserial(QString,QString)));

    WiFiManagerSocketClients = Q_NULLPTR;
    HotspotManagerSocketClients = Q_NULLPTR;
}

ChatServer::~ChatServer()
{
    m_pWebSocketServer->close();
    qDeleteAll(m_clients.begin(), m_clients.end());
}

void ChatServer::onNewConnection()
{
    QWebSocket *pSocket = m_pWebSocketServer->nextPendingConnection();
    connect(pSocket, &QWebSocket::textMessageReceived, this, &ChatServer::processMessage);
    connect(pSocket, &QWebSocket::disconnected, this, &ChatServer::socketDisconnected);
    m_clients << pSocket;
    emit connected(pSocket);
    qDebug() << "On New Connection from address : " << pSocket->peerName() << pSocket->localAddress().toString();
    if (clientNum <= 0)
    {
        clientNum = m_clients.length();
        emit onNumClientChanged(clientNum);
    }
    else {
        clientNum = m_clients.length();
    }

}
//var obj = JSON.parse('{"menuID":"input", "name":"S4_1", "inputgain":1, "outputgain":10}');
//var obj = JSON.parse('{"menuID":"nodeCfg", "nodeID":2, "nodeType":0, "nodeName":"t6tr1", "ipAddress":"10.45.110.11", "sipPort":"5060", "active":1}');
//var obj = JSON.parse('{"menuID":"connState", "nodeID":2, "connStatus":"Disconnected", "connDuration":"0", "trxStatus":"--"}');

void ChatServer::sendMessage(QString message, QWebSocket *pSender) {
    // ส่งแบบปลอดภัย: ต้องเช็คทั้ง pointer และสถานะ socket ก่อนทุกครั้ง
    if (isSocketReady(pSender)) {
        pSender->sendTextMessage(message);
    }
}

void ChatServer::sendMessageToWifi(QString message) {
    if (isSocketReady(WiFiManagerSocketClients)) {
        WiFiManagerSocketClients->sendTextMessage(message);
    }
    else {
        qWarning() << "WiFiManager socket is not ready, skip message:" << message;
    }
}

void ChatServer::sendMessageToHotspot(QString message) {
    if (isSocketReady(HotspotManagerSocketClients)) {
        HotspotManagerSocketClients->sendTextMessage(message);
    }
    else {
        qWarning() << "HotspotManager socket is not ready, skip message:" << message;
    }
}

void ChatServer::broadcastMessage(QString message){
    Q_FOREACH (QWebSocket *pClient, m_clients)
    {
        if (isSocketReady(pClient))
            pClient->sendTextMessage(message);
    }
}
void ChatServer::sentToserial(QString qmlJson,QString ttyTHSx)
{
    if (ttyTHSx == "ttyTHS1")
    {
        if (iComSerial_THS1 != nullptr)
        {
            iComSerial_THS1->sendTextMessage(qmlJson);
            qDebug() << "iComSerial_THS1->sendTextMessage" << qmlJson;
        }
    }
    else if (ttyTHSx == "ttyTHS2")
    {
        if (iComSerial_THS2 != nullptr)
        {
            iComSerial_THS2->sendTextMessage(qmlJson);
        }
    }
}
void ChatServer::socketDisconnected()
{
    QWebSocket *pClient = qobject_cast<QWebSocket *>(sender());
    if (pClient)
    {        
        m_clients.removeAll(pClient);
        pClient->deleteLater();
        if (pClient == iComSerial_THS1)
            iComSerial_THS1 = nullptr;
        else if (pClient == iComSerial_THS2)
            iComSerial_THS2 = nullptr;
        qDebug() << pClient->localAddress().toString() << "has disconect";
    }
    clientNum = m_clients.length();
    if (clientNum <= 0)
    {
        emit onNumClientChanged(clientNum);
    }

    if(HotspotManagerSocketClients == pClient){
        HotspotManagerSocketClients = Q_NULLPTR;
    }
    if(WiFiManagerSocketClients == pClient){
        WiFiManagerSocketClients = Q_NULLPTR;
    }
}
void ChatServer::updateNetworkInfo(quint8 dhcpmethod, QString ipaddress, QString subnet, QString gateway, QString pridns, QString secdns, QString ntpServer, QWebSocket *newClient)
{
    QString message = QString("{\"menuID\":\"network\", \"dhcpmethod\":%1, \"ipaddress\":\"%2\", \"subnet\":\"%3\", \"gateway\":\"%4\", \"pridns\":\"%5\", \"secdns\":\"%6\", \"ntpServer\":\"%7\"}")
            .arg(dhcpmethod).arg(ipaddress).arg(subnet).arg(gateway).arg(pridns).arg(secdns).arg(ntpServer);
    newClient->sendTextMessage(message);
}
void ChatServer::updateSystemInfo(QString SwVersion, QString HwVersion,bool ntp,QString ntpServer,QString timeLocation,QWebSocket *newClient)
{
    int dateTimeMethod;
    if (ntp){
        dateTimeMethod = 1;
    }else{
        dateTimeMethod = 2;
    }

    QString message = QString("{\"menuID\":\"system\", \"SwVersion\":\"%1\", \"HwVersion\":\"%2\", \"dateTimeMethod\":\"%3\", \"ntpServer\":\"%4\", \"location\":\"%5\"}")
            .arg(SwVersion).arg(HwVersion).arg(dateTimeMethod).arg(ntpServer).arg(timeLocation);
    newClient->sendTextMessage(message);
}

void ChatServer::commandProcess(QString message,QWebSocket *pSender){
//    message = message.replace(" ","");
    QJsonDocument d = QJsonDocument::fromJson(message.toUtf8());
    QJsonObject command = d.object();
    QString getCommand =  QJsonValue(command["menuID"]).toString();

    if (getCommand.contains("updateNTPServer"))
    {
        QString value = QJsonValue(command["ntpServer"]).toString();
        emit updateNTPServer(value);
    }
    else if (getCommand.contains("updateTime"))
    {
        QString value = QJsonValue(command["dateTime"]).toString();
        emit setcurrentDatetime(value);
    }
    else if (getCommand.contains("setLocation"))
    {
        QString value = QJsonValue(command["location"]).toString();
        emit setLocation(value);
    }
    else if (getCommand.contains("updateFirmware"))
    {
        emit updateFirmware();
    }
    else if (getCommand.contains("updateLocalNetwork"))
    {
        quint8 dhcpmethod =  QJsonValue(command["dhcpmethod"]).toInt();
        QString ipaddress =  QJsonValue(command["ipaddress"]).toString();
        QString subnet =  QJsonValue(command["subnet"]).toString();
        QString gateway =  QJsonValue(command["gateway"]).toString();
        QString pridns =  QJsonValue(command["pridns"]).toString();
        QString secdns =  QJsonValue(command["secdns"]).toString();
        QString ntpserver = QJsonValue(command["ntpServer"]).toString();
        QString phyNetworkName = QJsonValue(command["phyNetworkName"]).toString();
        qDebug() << dhcpmethod << ipaddress << subnet << gateway << pridns << secdns;
        qDebug() << "updateLocalNetwork Chatserver message" << message;
        emit updateNetwork(dhcpmethod, ipaddress, subnet, gateway, pridns, secdns, phyNetworkName);
    }
    else if (getCommand.contains("restartnetwork"))
    {
        emit restartnetwork();
    }
    else if (getCommand.contains("getMonitorPage"))
    {
        qDebug() << "socket getMonitorPage";
        emit getMonitorPage(pSender);
    }
    else if (getCommand.contains("getNetworkPage"))
    {
        emit getNetworkPage(pSender);
    }
    else if (getCommand.contains("getSystemPage"))
    {
        emit getSystemPage(pSender);
    }
    else if (getCommand.contains("getThruLan"))
    {
        emit getThruLan(pSender);
    }
    else if (getCommand.contains("getOid"))
    {
        emit getOid(pSender);
    }
    else if (getCommand.contains("getRole"))
    {
        emit getRole(pSender);
    }
    else if (getCommand.contains("updateTransmitter") || getCommand.contains("addTransmitter") || getCommand.contains("removeTransmitter"))
    {
        emit updateTransmitter(message);
    }
    else if (getCommand.contains("updaterole") || getCommand.contains("addrole") || getCommand.contains("removeRole") || getCommand.contains("selectedRole"))
    {
        emit updateRole(message);
    }
    else if (getCommand.contains("CalibrationEdit.ApplyCal"))
    {
        quint8 radioID =  QJsonValue(command["transmitterID"]).toInt();
        emit ApplyCal(radioID,message);
    }    
    else if (message.contains("iCom_ttyDev"))
    {
        if(QJsonValue(command["iCom_ttyDev"]).toString() == "ttyTHS1")
        {
            iComSerial_THS1 = pSender;
        }
        else if(QJsonValue(command["iCom_ttyDev"]).toString() == "ttyTHS2")
        {
            iComSerial_THS2 = pSender;
        }
        emit iComMessage(message);
//        qDebug() << "emit iComMessage(message)" << message << m_clients.length();
        Q_FOREACH (QWebSocket *pClient, m_clients)
        {
            if ((pClient == iComSerial_THS1) || (pClient == iComSerial_THS2))
            {

            }
            else
            {
//                qDebug() << "message" << message;
                pClient->sendTextMessage(message);
            }
        }
    }
    else if ((getCommand == "MCHSEL") || (getCommand == "MCHRFPWR") || (getCommand == "SETMSQLLV"))
    {
        if(QJsonValue(command["ttyDev"]).toString() == "ttyTHS1")
        {
            newCommand(message,"ttyTHS1");
        }
        else if(QJsonValue(command["ttyDev"]).toString() == "ttyTHS2")
        {
            newCommand(message,"ttyTHS2");
        }
    }
    else if(getCommand == "wifiFound"){
        emit updateRole(message);
        pSender->sendTextMessage(message);
        // qDebug() << "wifiFound getCommand" << message;
    }
    else if(getCommand == "hotspotFound"){
        emit updateRole(message);
        pSender->sendTextMessage(message);
        // qDebug() << "wifiFound getCommand" << message;
    }
    else if ((getCommand == "selectNetwork") || (getCommand == "disconnectwifi") || (getCommand == "wifiToggle") || (getCommand == "forgotwifi")){
        // emit updateRole(message);
        pSender->sendTextMessage(message);
        // qDebug() << "Wifi getCommand" << message;
    }
    else if(getCommand == "clearScan" || getCommand == "onWiFi" || getCommand == "offWiFi" || getCommand == "onwifi" || getCommand == "offwifi" || getCommand == "onhotspot" || getCommand == "offhotspot"|| getCommand == "onHotspot" || getCommand == "offHotspot"){
        qDebug() << "getCommand" << getCommand;
        emit updateRole(message);
    }
    else if(getCommand == "clearScan"){
        emit updateRole(message);
    }
    else if(getCommand == ("ssidName")){
        qDebug() << "::ssidName " << message;
        emit updateRole(message);
    }
    else if(getCommand == ("WiFiManagerSocketClients")){
        qDebug() << "::WiFiManagerSocketClients " << message;
        WiFiManagerSocketClients = pSender;
        // emit updateRole(message);
    }
    else if(getCommand == ("HotspotManagerSocketClients")){
        qDebug() << "::HotspotManagerSocketClients " << message;
        HotspotManagerSocketClients = pSender;
        emit updateRole(message);
    }
    else if(getCommand == ("addSNMP")){
        qDebug() << "::addSNMP " << message;
        emit updateRole(message);
    }
    else if(getCommand == ("updateSNMP")){
        qDebug() << "::updateSNMP " << message;
        emit updateRole(message);
    }
    else if(getCommand == "removeSNMP"){
        qDebug() << "::removeSNMP " << message;
        emit updateRole(message);
    }
    else {
        qDebug() << "chat server getCommand" << getCommand
                 << " getCommand.contains('getOid')" << getCommand.contains("getOid");
    }
}
void ChatServer::processMessage(QString message)
{
    QWebSocket *pSender = qobject_cast<QWebSocket *>(sender());
    if (message.contains("web:")){
        emit newConnection(message, pSender);
    }else {
//        qDebug() << message;
        commandProcess(message, pSender);
    }
}
