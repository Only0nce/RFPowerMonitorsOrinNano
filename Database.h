#ifndef DATABASE_H
#define DATABASE_H

#include <QObject>
#include <QSqlDatabase>
#include <QtSql>
#include <QString>
#include <QStringList>

class Database : public QObject
{
    Q_OBJECT
public:
    explicit Database(QString dbName, QString user, QString password, QString host, QObject *parent = nullptr);
    void createTablesIfNotExist();
    void restartMysql();
    bool database_createConnection();
    void insertDataLogger(int txIndex, double fwdPowerWatt, double fwdPowerDB, double maxPowerWatt, double rwdPowerWatt, double rwdPowerDB, double vswr, bool connectionStatus, QString stationName, int frequency, int duration, QString startLog, QString endLog);
    void updateDataLogger(int txIndex, int duration, bool state, QString endLog);
    void getDataloggerCount(int txIndex);
    void getTotal();
    void getTotal(int txIndex);
    void getTxID(int txIndex);
    void getTxIDOnline(int txIndex);
    int totalCount = 0,totalCountMax=0;
    int prevId = 0;
    void createScreenBlank();
    void updateScreenBlank(int newValue);
    void getScreenBlank();
    void getLogoutTimer();
    void createOidCommand();
    void selectOidCommands();
    struct OidCommand
    {
        int id=0;
        QString name="";
        QString freq="";
        QString rssi="";
        int visible=0;
    };
    QList<OidCommand> oidList;

signals:
    // void initNetwork();
    void mysqlError();
    void indexScreenBlank(int);
    void appendOidList(QList<OidCommand>);
    void updateDataSlot(OidCommand, int);
    void deleteOidCommand(OidCommand, int);
    void roleSignal(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void transmitterSignal(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void systemSettingsSignal(int ntp, const QString &ntpServer, const QString &timeLocation);
    void serialRadioSignal(int ttyTHS1, int ttyTHS2);
    void networkSignal(const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void roleSelectionSignal(int);
    void networkSelectionSignal(int,QString);
    void pwdMonitorSignal(QString);
    void logoutTimeSignal(int);

public slots:
    void insertOidCommand(int id, QString name, QString freq, QString rssi);
    void updateOidCommand(int id, QString name, QString freq, QString rssi);
    void deleteOidCommandById(int id);

    void updateRole(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void insertRole(int id, const QString &rolename, const QList<int> &txIDs, int rs232Id1, int rs232Id2);
    void deleteRole(int id);
    void insertTransmitter(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void updateTransmitter(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid);
    void deleteTransmitter(int txIndex);
    void insertSystemSettings(int ntp, const QString &ntpServer, const QString &timeLocation);
    void updateSystemSettings(int id, int ntp, const QString &ntpServer, const QString &timeLocation);
    void deleteSystemSettings(int id);
    void insertSerialRadio(int ttyTHS1, int ttyTHS2);
    void updateSerialRadio(int id, int ttyTHS1, int ttyTHS2);
    void deleteSerialRadio(int id);
    void insertNetwork(const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void updateNetwork(int id, const QString &interfaceName, const QString &dhcpmethod, const QString &ipaddress, const QString &subnet, const QString &gateway, const QString &pridns, const QString &secdns);
    void deleteNetwork(int id);
    void selectConfigTables();

    void insertRoleSelection(int roleId);
    void updateRoleSelection(int roleId);
    void deleteRoleSelection();

    void insertNetworkSelection(int roleId,QString name);
    void updateNetworkSelection(int roleId,QString name);
    void deleteNetworkSelection();

    void insertPwdMonitor(QString pwd);
    void updatePwdMonitor(QString pwd);
    void deletePwdMonitor();

    void insertLogoutTimer(int time);
    void updateLogoutTimer(int time);
    void deleteLogoutTimer();

private:
    QSqlDatabase db;

};

#endif // DATABASE_H
