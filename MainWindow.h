#ifndef MAINWINDOW_H
#define MAINWINDOW_H
#define XMLFILECONFIG "/etc/RFPowerMonitor/RFPowerMonitor.xml"

#define SWVERSION "22042026 V1"
#define HWVERSION "iVeweNano 2026"
#include <QObject>
#include <QtCore>
#include <QDebug>
#include <QSettings>
#include <QDir>
#include <QXmlStreamReader>
#include <QFile>
#include <QJsonDocument>
#include <QJsonObject>
#include <QFont>
#include <QDateTime>
#include <QTimer>
#include "newGPIOClass.h"
#include "ChatServer.h"
#include "SocketClient.h"
#include "networkmng.h"
#include "Database.h"
#include "SnmpWalker.h"

#define GPIO00	131     //"479"		//GPIO33_PZ.01		tegra234-gpio = (23*8)+1 = 185
#define GPIO01	105     //"453"		//GPIO33_PQ.05		tegra234-gpio = (15*8)+5 = 125
#define GPIO02	98     //"446"		//GPIO33_PP.06		tegra234-gpio = (14*8)+6 = 118
#define GPIO03	12    //"328"		//GPIO33_PCC.00		tegra234-gpio-aon = (02*8)+0 = 16
#define GPIO04	13    //"329"		//GPIO33_PCC.01		tegra234-gpio-aon = (02*8)+1 = 17
#define GPIO05 	14    //"330"		//GPIO33_PCC.02		tegra234-gpio-aon = (02*8)+2 = 18
#define GPIO06	15    //"331"		//GPIO33_PCC.03		tegra234-gpio-aon = (02*8)+3 = 19
#define GPIO07  41     //"389"		//GPIO33_PG.06		tegra234-gpio = (06*8)+6 = 54
#define GPIO08  102     //"450"		//GPIO33_PQ.02		tegra234-gpio = (15*8)+2 = 122 // NV_THERM_FAN_TACH0
#define GPIO09	144    //"492"		//GPIO33_PAC.06		tegra234-gpio = (24*8)+6 = 198
#define GPIO10	25   //"341"		//GPIO33_PEE.02		tegra234-gpio-aon = (04*8)+2 = 34 //มีปัญหา
#define GPIO11	106     //"454"		//GPIO33_PQ.06		tegra234-gpio = (15*8)+6 = 126
#define GPIO12	85     //"433"		//GPIO33_PN.01		tegra234-gpio = (13*8)+1 = 105
#define GPIO13  43     //"391"		//GPIO33_PH.00		tegra234-gpio = (07*8)+0 = 56
#define GPIO14	117     //"465"		//GPIO33_PX.03		tegra234-gpio = (21*8)+3 = 171


#define DISPLAYOFFPIN "gpiochip0",GPIO14
#define WIFI "gpiochip0",GPIO02
#define WIFI_WAKE "gpiochip1",GPIO03
#define WIFI_DIS "gpiochip1",GPIO05
#define WIFI_ACT "gpiochip1",GPIO06
class MainWindow : public QObject
{
    Q_OBJECT
public:
    explicit MainWindow(QObject *parent = nullptr);
    ~MainWindow();
    struct OidCommand {
        int     id;
        QString name;
        bool    hasRxRadio;
        QString ip;
        QString oidFrequency;
        QString oidRssi;
        QString oidStatus;
        QString oidSqlLevel;
        QString snmpCommunity;
        QString snmpPort;
        int     pollInterval;
        bool    visible;

        QString toDebugString() const
        {
            return QString(
                       "OidCommand { "
                       "id=%1, "
                       "name=\"%2\", "
                       "hasRxRadio=%3, "
                       "ip=%4, "
                       "oidFrequency=%5, "
                       "oidRssi=%6, "
                       "oidStatus=%7, "
                       "oidSqlLevel=%8, "
                       "snmpCommunity=%9, "
                       "snmpPort=%10, "
                       "pollInterval=%11, "
                       "visible=%12 "
                       "}"
                       )
                .arg(id)
                .arg(name)
                .arg(hasRxRadio)
                .arg(ip)
                .arg(oidFrequency)
                .arg(oidRssi)
                .arg(oidStatus)
                .arg(oidSqlLevel)
                .arg(snmpCommunity)
                .arg(snmpPort)
                .arg(pollInterval)
                .arg(visible);
        }

        void debugPrint() const
        {
            qDebug().noquote() << "debug all value oid << " << toDebugString();
        }

    };

    QList<OidCommand> oidList;


signals:
    void sendMessageToWifi(QString);
    void snmpget(const QString &ipAddress, const QString &community, const QString &oidStr, int timeoutMs);
    void socketClientsendMessage(QString);
    void cppCommand(QVariant jsonMsg);
    void sentToserial(QString qmlJson,QString ttyTHSx);
    void insertOidCommand(int id, QString name, bool hasRxRadio, QString ip,
                          QString oidFrequency, QString oidRssi,
                          QString oidStatus, QString oidSqlLevel,
                          QString snmpCommunity, QString snmpPort, int pollInterval);
    void updateOidCommand(int id, QString name, bool hasRxRadio, QString ip,
                          QString oidFrequency, QString oidRssi,
                          QString oidStatus, QString oidSqlLevel,
                          QString snmpCommunity, QString snmpPort, int pollInterval);
    void deleteOidCommandById(int id);

    void updateRoleSignal(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void insertRoleSignal(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void deleteRoleSignal(int id);
    void insertTransmitterSignal(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void updateTransmitterSignal(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void deleteTransmitterSignal(int txIndex);
    void insertSystemSettingsSignal(int ntp, const QString &ntpServer, const QString &timeLocation);
    void updateSystemSettingsSignal(int id, int ntp, const QString &ntpServer, const QString &timeLocation);
    void deleteSystemSettingsSignal(int id);
    void insertSerialRadioSignal(int ttyTHS1, int ttyTHS2);
    void updateSerialRadioSignal(int id, int ttyTHS1, int ttyTHS2);
    void deleteSerialRadioSignal(int id);
    void insertNetworkSignal(const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void updateNetworkSignal(int id, const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void deleteNetworkSignal(int id);
    void insertRoleSelectionSignal(int roleId);
    void updateRoleSelectionSignal(int roleId);
    void deleteRoleSelectionSignal();
    void insertNetworkSelectionSignal(int select,QString name);
    void updateNetworkSelectionSignal(int select,QString name);
    void deleteNetworkSelectionSignal();

private:
    SnmpWalker *walker;
    NetWorkMng *systemAndNetwork;
    ChatServer *chatServer;
    Database *myDatabase;
    newGPIOClass *BacklightDisplay = nullptr;
    newGPIOClass *WifiPin = nullptr;
    newGPIOClass *Wifiwake = nullptr;
    newGPIOClass *Wifidis = nullptr;
    newGPIOClass *Wifiact = nullptr;
    // GPIOClass *BacklightDisplay;


    QString ssidNameHotspot="";
    QString pwdHotspot="iView2025";
    bool PTT = false;
    bool state_online = false;
    bool state_offline = false;
    QString lineToken = "/etc/lineToken";

    QString currentSsidName;
    // Helper สำหรับส่งข้อความไป service Wi‑Fi / Hotspot แบบปลอดภัย
    bool hasWifiFeature() const;
    bool has5gFeature() const;
    bool sendToWiFiManager(const QString &message);
    bool sendToHotspotManager(const QString &message);
    void emitClearWifiScanToQml();

    void readXMLConfigFile();
    void writeXMLConfigFile();
    void sendOidListCommand(int id);
    void sendAllTransmitterToQml(int id);
    void sendAllTransmitterInfoToQml(int id);
    void sendLineNotify(QString message);
    void sendAllRoleToQml(int id);
    void offDisplay();
    void onDisplay();

    bool foundfileupdate = false;
    int updateStatus = 0;

    QStringList findFile();
    void scanFileUpdate();


    struct phyNetwork
    {
        QString dhcpmethod;
        QString ipaddress;
        QString subnet;
        QString gateway;
        QString pridns;
        QString secdns;
        QString macAddress;
    };

    struct transmitter
    {
        int txIndex = 0;
        double fwdPowerWatt = 0;
        double fwdPowerDB = 0;
        double maxFwdPowerWatt = 0;
        double maxFwdPowerDB = 0;
        double rwdPowerWatt = 0;
        double rwdPowerDB = 0;
        double maxRwdPowerWatt = 0;
        double maxRwdPowerDB = 0;
        double vswr = 1;
        bool connectionStatus = false;
        QDateTime lastMessage;
        int timeout = 5;
        QString stationName = "";
        int frequency = 0;
        int databaseId = 0;
        int webIndex = 0;
        bool visible = true;
        bool insertDataLogger = false;
        bool disconnectInsertLocked = false;
        bool insertLineSeries = false;
        QString ipAddress = "";
        double log_fwdPowerWatt = 0;
        double log_fwdPowerDB = 0;
        double log_rwdPowerWatt = 0;
        double log_rwdPowerDB = 0;
        double rwdVoltage = 0;
        double fwdVoltage = 0;
        double log_vswr = 0;
        int log_eventDuration = 0;
        QString log_dateStart = "";
        QString log_timeStart = "";
        double calLowVoltage = 0;
        double calHighVoltage = 0;
        double calLowPower = 0;
        double calHighPower = 0;
        double calRwdOffset = 0;
        QDateTime startLog = QDateTime::currentDateTime();
        QDateTime startConnect = QDateTime::currentDateTime();
        QDateTime endLog = QDateTime::currentDateTime();
        SocketClient *socketClient;
        double vswr_max = 2;
        bool vswr_failed = false;

        bool last_state = NULL;
        bool current_state = false;
        bool changed = false;

        void change_state(bool new_state){
            if(new_state != current_state){
                changed = true;
                last_state = current_state;
                current_state = new_state;
                qWarning() << "last_state -> " << last_state
                           << " new_state -> " << new_state;
                if(new_state == true){
                    disconnectInsertLocked = false;
                    qWarning() << "disconnectInsertLocked -> " << disconnectInsertLocked;
                }
            }
            else{
                // changed = false;
            }
        }

        QString receive_ipaddress = "";
        int oid = 0;
        int receive_enable = 0;
        int count_receive = 0;
        QStringList cmd_get_snmp;
        double alertRssi;
        double warningRssi;
        double alertVSWR;
        double warningVSWR;
        double rssiReceive;
        double VSWRReceive;
        int alertPowerWatt = 0;
        int warningPowerWatt = 0;
        int interval;

        QString toDebugString() const
        {
            return QString(
                       "transmitter { "
                       "txIndex=%1, "
                       "stationName=\"%2\", "
                       "ipAddress=%3, "
                       "frequency=%4, "
                       "connectionStatus=%5, "
                       "visible=%6, "
                       "fwdPowerWatt=%7, "
                       "fwdPowerDB=%8, "
                       "rwdPowerWatt=%9, "
                       "rwdPowerDB=%10, "
                       "vswr=%11, "
                       "rssiReceive=%12, "
                       "VSWRReceive=%13, "
                       "alertPowerWatt=%14, "
                       "warningPowerWatt=%15, "
                       "alertRssi=%16, "
                       "warningRssi=%17, "
                       "alertVSWR=%18, "
                       "warningVSWR=%19, "
                       "receive_enable=%20, "
                       "receive_ipaddress=%21, "
                       "oid=%22, "
                       "interval=%23, "
                       "count_receive=%24, "
                       "socketClient=%25, "
                       "lastMessage=%26 "
                       "}"
                       )
                .arg(txIndex)
                .arg(stationName)
                .arg(ipAddress)
                .arg(frequency)
                .arg(connectionStatus)
                .arg(visible)
                .arg(fwdPowerWatt, 0, 'f', 3)
                .arg(fwdPowerDB, 0, 'f', 3)
                .arg(rwdPowerWatt, 0, 'f', 3)
                .arg(rwdPowerDB, 0, 'f', 3)
                .arg(vswr, 0, 'f', 3)
                .arg(rssiReceive)
                .arg(VSWRReceive, 0, 'f', 3)
                .arg(alertPowerWatt)
                .arg(warningPowerWatt)
                .arg(alertRssi, 0, 'f', 3)
                .arg(warningRssi, 0, 'f', 3)
                .arg(alertVSWR, 0, 'f', 3)
                .arg(warningVSWR, 0, 'f', 3)
                .arg(receive_enable)
                .arg(receive_ipaddress)
                .arg(oid)
                .arg(interval)
                .arg(count_receive)
                .arg(socketClient ? "not null" : "null")
                .arg(lastMessage.isValid() ? lastMessage.toString("yyyy-MM-dd HH:mm:ss") : "invalid");
        }

        void debugPrint() const
        {
            qDebug().noquote() << "debugPrint() << " << toDebugString();
        }
    };

    struct role
    {
        int id = 0;
        QList<int> tx_list;
        QString name;
        int rs232Id1 = false;
        int rs232Id2 = false;
        int visible = true;
        int currentActive = false;
    };

    double radio_temp_max = 55;
    bool radio1_temp_failed = false;
    bool radio2_temp_failed = false;

    phyNetwork eth0,wlan0,Hotspot;

    QList<transmitter *> all_transmitter_list;
    QList<transmitter *> view_transmitter_list;

    QList<role *> role_list;
    QList<int> tx_list;

    int SerialRadio_ttyTHS1_ID = -1;
    int SerialRadio_ttyTHS2_ID = -1;

    int currentRoleSelected = -1;
    int currentNetworkSelected = 2;

    QTimer *testDataLoggerTimer;
    QTimer *getCurrentDateTime;

    bool ntp = false;
    QString timeLocation = "";
    QString ntpServer = "";
    QString SwVersion = SWVERSION;
    QString HwVersion = HWVERSION;
    bool displayOn = true;

    //set hwclock
    void setHwclockFromSystem();
    void setSystemFromHwclock();

    //QTimer
    QTimer *setTimeHWClock;
    QTimer *getIndexTimer;
    QTimer *turnOffWifi;
    QTimer *getSNMP;

    struct deviceRcms
    {
        QList<QString> ip;
        int all_device = 0;
        int connect = 0;
        uint8_t disconnect = 0;
    };
    deviceRcms dev;
    QString pwdMonitor="";
    int logout=0;
    QString getRoleNameById(int id);
    int oldOid=0,newOid=0;
    bool updateToQmlVariable=false;

public slots:
    void connected(QString);
    void wifiAddressSlot(phyNetwork);
    void cppSubmitTextFiled(QString qmlCommand);
    void timerProcess();
    void sendtoqml(QString jsonData);
    void indexScreenBlank(int);
    void appendOidList(QList<OidCommand>);
    void updateDataSlot(OidCommand,int);
    void deleteOidCommand(OidCommand, int);
    void connectedServer(QWebSocket *newClient);
    void pwdMonitorSlot(QString);
    void logoutTimeSignal(int);
    void initTransmitteVal(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);

private slots:
    void initNetwork();
    void receiveLoop();
    void turnOffWifiSlot();
    void roleSlot(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void transmitterSlot(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void systemSettingsSlot(int ntp, const QString &ntpServer, const QString &timeLocation);
    void serialRadioSlot(int ttyTHS1, int ttyTHS2);
    void networkSlot(const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void roleSelectionSlot(int);
    void networkSelectionSlot(int,QString);

    void onSnmpEntryFound(const QString &oid, const QString &value);
    void onSnmpFinished();
    void onSnmpError(const QString &error);
    void setTimeHWClockSlot();
    void getIndexTimerSlot();
    void updateNetwork(quint8 DHCP, QString LocalAddress, QString Netmask, QString Gateway, QString DNS1, QString DNS2, QString phyNetworkName);
    void updateNetworkInfo(qint8 dhcpmethod, QString ipaddress, QString subnet, QString gateway, QString pridns, QString secdns, QString ntpServer,QString macAddress, QString phyNetworkName);
    void updateNewAddress();
    void restartnetwork();
    void setLocation(QString location);
    void getTimezone();
    void updateNTPServer(QString value);
    void setcurrentDatetime(QString value);
    void broadcastCurrentDateTime();

    void getMonitorPage(QWebSocket *webSender);
    void getNetworkPage(QWebSocket *webSender);
    void getThruLan(QWebSocket *webSender);
    void getOid(QWebSocket *webSender);
    void getRole(QWebSocket *webSender);
    void getSystemPage(QWebSocket *webSender);

    void socketClientClosed(int txIndex, QString ipaddress);
    void TextMessageReceived(QString message,int txIndex, QString ipaddress);
    void turnoffBackLight(bool val);

    void updateFirmware();
    void ApplyCal(quint8 radioID, QString message);

};

#endif // MAINWINDOW_H
