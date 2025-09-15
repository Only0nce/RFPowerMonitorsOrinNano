#include "Database.h"

Database::Database(QString dbName, QString user, QString password, QString host,QObject *parent) :
    QObject(parent)
{
    db = QSqlDatabase::addDatabase("QMYSQL");
    db.setHostName(host);
    db.setDatabaseName(dbName);
    db.setUserName(user);
    db.setPassword(password);
    database_createConnection();
    createScreenBlank();
    createOidCommand();
    createTablesIfNotExist();
}

void Database::restartMysql()
{
    system("systemctl stop mysqld");
    system("systemctl start mysqld");

    qDebug() << "Restart MySQL";
}

bool Database::database_createConnection()
{
    if (!db.open()) {
        qDebug() << "database error! database can not open.";
        emit mysqlError();
        restartMysql();
        return false;
    }
    db.close();
    qDebug() << "Database connected";

    return true;
}

void Database::selectConfigTables()
{
    qDebug() << "selectConfigTables";
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery query(db);

    // --- roleIdSelected ---
    if (query.exec("SELECT * FROM roleIdSelected")) {
        while (query.next()) {
            int roleId         = query.value("roleId").  toInt();

            // qDebug() << "[roleIdSelected]"
            //          << "roleId:"   << roleId;
            emit roleSelectionSignal(roleId);
        }
    } else {
        qDebug() << "SELECT roleIdSelected failed:" << query.lastError().text();
    }

    if (query.exec("SELECT * FROM NetworkSelected")) {
        while (query.next()) {
            int select         = query.value("select").  toInt();
            QString name         = query.value("name").  toString();
            qDebug() << "[NetworkSelected]"
                     << "select:"   << select
                     << "name:"   << name;
            emit networkSelectionSignal(select,name);
        }
    } else {
        qDebug() << "SELECT NetworkSelected failed:" << query.lastError().text();
    }

    // --- TransmitterList ---
    if (query.exec("SELECT * FROM TransmitterList")) {
        while (query.next()) {
            int txIndex         = query.value("txIndex").   toInt();
            int maxFwdPowerWatt = query.value("maxFwdPowerWatt").toInt();
            int alertFwdPowerWatt = query.value("alertFwdPowerWatt").toInt();
            int warningFwdPowerWatt = query.value("warningFwdPowerWatt").toInt();
            double alertRssi = query.value("alertRssi").toDouble();
            double warningRssi = query.value("warningRssi").toDouble();
            int interval = query.value("interval").toInt();
            double alertVSWR = query.value("alertVSWR").toDouble();
            double warningVSWR = query.value("warningVSWR").toDouble();
            QString stationName = query.value("stationName").toString();
            double frequency    = query.value("frequency").   toDouble();
            QString ipAddress   = query.value("ipAddress").  toString();
            int snmpEnable      = query.value("receive_enable").toInt();
            QString receive_ipaddress   = query.value("receive_ipaddress").toString();
            int oid             = query.value("oid").         toInt();

            // qDebug() << "[TransmitterList]"
            //          << "txIndex:" << txIndex
            //          << "maxFwdPowerWatt:" << maxFwdPowerWatt
            //          << "stationName:" << stationName
            //          << "frequency:" << frequency
            //          << "ipAddress:" << ipAddress
            //          << "receive_enable:" << snmpEnable
            //          << "receive_ipaddress:" << receive_ipaddress
            //          << "oid:" << oid;
            emit transmitterSignal(txIndex,maxFwdPowerWatt,alertFwdPowerWatt,warningFwdPowerWatt,alertRssi,warningRssi,interval,alertVSWR,warningVSWR,stationName,frequency,ipAddress,snmpEnable,receive_ipaddress,oid);
        }
    } else {
        qDebug() << "SELECT TransmitterList failed:" << query.lastError().text();
    }

    // --- RoleList ---
    if (query.exec("SELECT * FROM RoleList")) {
        while (query.next()) {
            int id             = query.value("id").       toInt();
            QString rolename   = query.value("rolename").toString();
            QList<int> txIDs;
            int rs232Id1       = query.value("rs232Id1"). toInt();
            int rs232Id2       = query.value("rs232Id2"). toInt();

            // อ่าน txID1–txID16
            // QStringList txIDs;
            for (int i = 1; i <= 16; ++i) {
                int txid = query.value(QString("txID%1").arg(i)).toInt();
                txIDs.append(txid);
            }

            // qDebug() << "[RoleList]"
            //          << "id:" << id
            //          << "rolename:" << rolename
            //          << "txIDs:" << txIDs
            //          << "rs232Id1:" << rs232Id1
            //          << "rs232Id2:" << rs232Id2;

            emit  roleSignal(id,rolename,txIDs,rs232Id1,rs232Id2);
        }
    } else {
        qDebug() << "SELECT RoleList failed:" << query.lastError().text();
    }

    // --- SerialRadio ---
    if (query.exec("SELECT ttyTHS1, ttyTHS2 FROM SerialRadio ORDER BY id DESC LIMIT 1")) {
        if (query.next()) {
            int tty1 = query.value("ttyTHS1").toInt();
            int tty2 = query.value("ttyTHS2").toInt();
            // qDebug() << "[SerialRadio]"
            //          << "ttyTHS1:" << tty1
            //          << "ttyTHS2:" << tty2;
            emit serialRadioSignal(tty1,tty2);
        }
    } else {
        qDebug() << "SELECT SerialRadio failed:" << query.lastError().text();
    }

    if (! query.exec(
            "SELECT interface, dhcpmethod, ipaddress, subnet, gateway, pridns, secdns "
            "FROM Network"
            ))
    {
        qWarning() << "SELECT Network failed:" << query.lastError().text();
        return;
    }

    while (query.next()) {
        QString interface = query.value("interface").toString();
        QString dhcp      = query.value("dhcpmethod").toString();
        QString ip        = query.value("ipaddress").toString();
        QString subnet    = query.value("subnet").toString();
        QString gateway   = query.value("gateway").toString();
        QString priDns    = query.value("pridns").toString();
        QString secDns    = query.value("secdns").toString();

        qDebug() << "[Network]"
                 << "iface="     << interface
                 << "dhcpmethod="<< dhcp
                 << "ip="        << ip
                 << "subnet="    << subnet
                 << "gateway="   << gateway
                 << "priDNS="    << priDns
                 << "secDNS="    << secDns;

        // emit one signal per row:
        emit networkSignal(interface,
                           dhcp,
                           ip,
                           subnet,
                           gateway,
                           priDns,
                           secDns);
    }

    // --- SystemSettings ---
    if (query.exec("SELECT ntp, ntpServer, timeLocation "
                   "FROM SystemSettings ORDER BY id DESC LIMIT 1")) {
        if (query.next()) {
            int ntp            = query.value("ntp").         toInt();
            QString ntpServer  = query.value("ntpServer").   toString();
            QString timeLoc    = query.value("timeLocation").toString();

            // qDebug() << "[SystemSettings]"
            //          << "ntp:"          << ntp
            //          << "ntpServer:"    << ntpServer
            //          << "timeLocation:" << timeLoc;
            emit systemSettingsSignal(ntp,ntpServer,timeLoc);
        }
    } else {
        qDebug() << "SELECT SystemSettings failed:" << query.lastError().text();
    }

    // --- OidCommand ---
    if (query.exec("SELECT id, name, freq, rssi FROM listOidCommand")) {
        while (query.next()) {
            int id         = query.value("id").  toInt();
            QString name   = query.value("name").toString();
            QString freq   = query.value("freq").toString();
            QString rssi   = query.value("rssi").toString();

            // qDebug() << "[OidCommand]"
            //          << "id:"   << id
            //          << "name:" << name
            //          << "freq:" << freq
            //          << "rssi:" << rssi;
        }
    } else {
        qDebug() << "SELECT OidCommand failed:" << query.lastError().text();
    }

    // --- PwdCommand ---
    if (query.exec("SELECT pwd FROM PwdMonitor")) {
        while (query.next()) {
            QString pwd   = query.value("pwd").toString();

            qDebug() << "[pwd]" << pwd;
            emit pwdMonitorSignal(pwd);
        }
    } else {
        qDebug() << "SELECT PwdCommand failed:" << query.lastError().text();
    }

    // --- LogoutTimerCommand ---
    if (query.exec("SELECT logout FROM LogoutTimer")) {
        while (query.next()) {
            int logout   = query.value("logout").toInt();

            qDebug() << "[logout]" << logout;
            emit logoutTimeSignal(logout);
        }
    } else {
        qDebug() << "SELECT LogoutTimer failed:" << query.lastError().text();
    }
    db.close();
}

// Insert a new roleIdSelected (only if no row exists)
void Database::insertRoleSelection(int roleId)
{
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery query(QSqlDatabase::database());
    // Check if there's already a row
    // if (query.exec("SELECT COUNT(*) FROM Settings") && query.next()) {
    //     int count = query.value(0).toInt();
    //     if (count > 0) {
    //         qDebug() << "Settings already has a row; use updateRoleSelection() instead.";
    //         return;
    //     }
    // }

    query.prepare("INSERT INTO roleIdSelected VALUES (:roleId)");
    query.bindValue(":roleId", roleId);
    if (!query.exec()) {
        qDebug() << "insertRoleSelection failed:" << query.lastError().text();
    } else {
        qDebug() << "Inserted roleIdSelected =" << roleId;
    }
    db.close();
}

// Update the existing roleIdSelected (all rows)
// If no rows exist, insert first
void Database::updateRoleSelection(int roleId)
{
    if (!db.open())
    {
        qWarning() << "c++: ERROR! " << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery checkQuery(db);
    if (!checkQuery.exec("SELECT COUNT(*) FROM roleIdSelected")) {
        qWarning() << "Check query failed:" << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool hasData = false;
    if (checkQuery.next()) {
        hasData = (checkQuery.value(0).toInt() > 0);
    }

    if (!hasData) {
        QSqlQuery insertQuery(db);
        insertQuery.prepare("INSERT INTO roleIdSelected (roleId) VALUES (:roleId)");
        insertQuery.bindValue(":roleId", roleId);
        if (!insertQuery.exec()) {
            qWarning() << "Insert failed:" << insertQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Inserted new roleIdSelected with roleId =" << roleId;
    }
    else {
        QSqlQuery updateQuery(db);
        updateQuery.prepare("UPDATE roleIdSelected SET roleId = :roleId");
        updateQuery.bindValue(":roleId", roleId);
        if (!updateQuery.exec()) {
            qWarning() << "Update failed:" << updateQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Updated roleIdSelected to" << roleId;
    }

    db.close();
}


// Delete the roleIdSelected row(s)
void Database::deleteRoleSelection()
{
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery query(QSqlDatabase::database());
    if (!query.exec("DELETE FROM roleIdSelected")) {
        qDebug() << "deleteRoleSelection failed:" << query.lastError().text();
    } else {
        qDebug() << "All Settings rows deleted.";
    }
    db.close();
}

void Database::insertNetworkSelection(int select, QString name){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery checkQuery(db);
    checkQuery.prepare(R"(
        SELECT *
        FROM NetworkSelected
        LIMIT 1
    )");

    if (!checkQuery.exec()) {
        qWarning() << "Database::NetworkSelection: ตรวจสอบ existence ล้มเหลว:"
                   << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }
    if (checkQuery.next()) {
        // ถ้า next() คืน true แปลว่าพบแถวแล้ว
        qDebug() << "Database::NetworkSelection: มีอยู่แล้ว ไม่ทำการ INSERT";
        db.close();
        return;
    }

    QSqlQuery query(QSqlDatabase::database());
    query.prepare("INSERT INTO NetworkSelected,name VALUES (:select,:name)");
    query.bindValue(":select", select);
    query.bindValue(":name", name);
    if (!query.exec()) {
        qDebug() << "insertNetworkSelection failed:" << query.lastError().text();
    } else {
        qDebug() << "Inserted NetworkSelected =" << select;
    }
    db.close();
}
void Database::updateNetworkSelection(int select, QString name){
    if (!db.open()) {
        qWarning() << "c++: ERROR! " << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    bool exists = false;
    {
        QSqlQuery checkQuery(db);
        checkQuery.prepare("SELECT 1 FROM NetworkSelected LIMIT 1");
        if (!checkQuery.exec()) {
            qWarning() << "Database::updateNetworkSelection: check failed:" << checkQuery.lastError().text();
            emit mysqlError();
            db.close();
            return;
        }
        exists = checkQuery.next(); // true ถ้ามีข้อมูล
    }

    QSqlQuery query(db);
    if (exists) {
        // มีข้อมูลแล้ว → UPDATE
        query.prepare("UPDATE NetworkSelected SET selectNetwork = :select, name = :name");
    } else {
        // ไม่มีข้อมูล → INSERT
        query.prepare("INSERT INTO NetworkSelected (selectNetwork, name) VALUES (:select, :name)");
    }

    query.bindValue(":select", select);
    query.bindValue(":name", name);

    if (!query.exec()) {
        qWarning() << "Database::updateNetworkSelection failed:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << (exists ? "Updated" : "Inserted") << "NetworkSelected to" << select << name;
    }

    db.close();
}
void Database::deleteNetworkSelection(){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery query(QSqlDatabase::database());
    if (!query.exec("DELETE FROM NetworkSelected")) {
        qDebug() << "deleteNetworkSelected failed:" << query.lastError().text();
    } else {
        qDebug() << "All NetworkSelected rows deleted.";
    }
    db.close();
}

void Database::createTablesIfNotExist()
{
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery query;

    QString createSettings =
        "CREATE TABLE IF NOT EXISTS roleIdSelected ("
        "  roleId INT"
        ");";

    QString createNetworkSelect =
        "CREATE TABLE IF NOT EXISTS NetworkSelected ("
        "  selectNetwork INT,"
        "  name VARCHAR(64)"
        ");";

    QString createTransmitterList =
        "CREATE TABLE IF NOT EXISTS TransmitterList ("
        "txIndex INT PRIMARY KEY,"
        "maxFwdPowerWatt DOUBLE,"
        "alertFwdPowerWatt DOUBLE,"
        "warningFwdPowerWatt DOUBLE,"
        "alertRssi DOUBLE,"
        "warningRssi DOUBLE,"
        "`interval` TINYINT,"
        "alertVSWR DOUBLE,"
        "warningVSWR DOUBLE,"
        "stationName VARCHAR(64),"
        "frequency VARCHAR(64),"
        "ipAddress VARCHAR(64),"
        "receive_enable TINYINT,"
        "receive_ipaddress VARCHAR(64),"
        "oid INT"
        ");";

    QString createRoleList =
        "CREATE TABLE IF NOT EXISTS RoleList ("
        "id INT PRIMARY KEY,"
        "rolename VARCHAR(64),"
        "txID1 INT, txID2 INT, txID3 INT, txID4 INT,"
        "txID5 INT, txID6 INT, txID7 INT, txID8 INT,"
        "txID9 INT, txID10 INT, txID11 INT, txID12 INT,"
        "txID13 INT, txID14 INT, txID15 INT, txID16 INT,"
        "rs232Id1 INT,"
        "rs232Id2 INT"
        ");";

    QString createSerialRadio =
        "CREATE TABLE IF NOT EXISTS SerialRadio ("
        "id INT AUTO_INCREMENT PRIMARY KEY,"
        "ttyTHS1 INT,"
        "ttyTHS2 INT"
        ");";

    QString createNetwork =
        "CREATE TABLE IF NOT EXISTS Network ("
        "id INT AUTO_INCREMENT PRIMARY KEY,"
        "interface VARCHAR(32),"
        "dhcpmethod VARCHAR(32),"
        "ipaddress VARCHAR(64),"
        "subnet VARCHAR(64),"
        "gateway VARCHAR(64),"
        "pridns VARCHAR(64),"
        "secdns VARCHAR(64)"
        ");";

    QString createSystemSettings =
        "CREATE TABLE IF NOT EXISTS SystemSettings ("
        "id INT AUTO_INCREMENT PRIMARY KEY,"
        "ntp TINYINT,"
        "ntpServer VARCHAR(64),"
        "timeLocation VARCHAR(64)"
        ");";

    QString createPwdMonitor =
        "CREATE TABLE IF NOT EXISTS PwdMonitor ("
        "  pwd VARCHAR(32)"
        ");";

    QString createLogoutTimer =
        "CREATE TABLE IF NOT EXISTS LogoutTimer ("
        "  logout INT"
        ");";

    QStringList tableQueries = {
        createSettings,
        createNetworkSelect,
        createTransmitterList,
        createRoleList,
        createSerialRadio,
        createNetwork,
        createSystemSettings,
        createPwdMonitor,
        createLogoutTimer
    };

    for (const QString &sql : tableQueries) {
        if (!query.exec(sql)) {
            qDebug() << "Failed to create table:" << query.lastError().text();
        } else {
            qDebug() << "Table created successfully.";
        }
    }

    // emit initNetwork();
    db.close();
}

void Database::updateRole(int id,
                const QString &rolename,
                const QList<int> &txIDs, // ต้องมี 16 ค่า
                int rs232Id1,
                int rs232Id2)
{
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    if (txIDs.size() != 16) {
        qDebug() << "❌ txIDs ต้องมี 16 ค่า!";
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        UPDATE RoleList SET
            rolename = :rolename,
            txID1 = :txID1, txID2 = :txID2, txID3 = :txID3, txID4 = :txID4,
            txID5 = :txID5, txID6 = :txID6, txID7 = :txID7, txID8 = :txID8,
            txID9 = :txID9, txID10 = :txID10, txID11 = :txID11, txID12 = :txID12,
            txID13 = :txID13, txID14 = :txID14, txID15 = :txID15, txID16 = :txID16,
            rs232Id1 = :rs232Id1,
            rs232Id2 = :rs232Id2
        WHERE id = :id
    )");

    query.bindValue(":rolename", rolename);

    for (int i = 0; i < 16; ++i) {
        query.bindValue(QString(":txID%1").arg(i + 1), txIDs[i]);
    }

    query.bindValue(":rs232Id1", rs232Id1);
    query.bindValue(":rs232Id2", rs232Id2);
    query.bindValue(":id", id);

    if (!query.exec()) {
        qDebug() << "❌ Failed to update RoleList:" << query.lastError().text();
        return;
    }

    qDebug() << "✅ Role updated successfully (id =" << id << ")";
    db.close();
}

void Database::insertRole(int id,
                          const QString &rolename,
                          const QList<int> &txIDs, // ต้องมี 16 ค่า
                          int rs232Id1,
                          int rs232Id2)
{
    // 1. เปิดการเชื่อมต่อฐานข้อมูล
    if (!db.open()) {
        qWarning() << "Database::insertRole: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    // 2. ตรวจสอบรายการ txIDs
    if (txIDs.size() != 16) {
        qWarning() << "Database::insertRole: txIDs ต้องมี 16 ค่า (ตอนนี้มี" << txIDs.size() << "ค่า)!";
        return;
    }

    // 3. เตรียมคำสั่ง INSERT
    QSqlQuery query;
    query.prepare(R"(
        INSERT INTO RoleList (
            id, rolename,
            txID1,  txID2,  txID3,  txID4,
            txID5,  txID6,  txID7,  txID8,
            txID9,  txID10, txID11, txID12,
            txID13, txID14, txID15, txID16,
            rs232Id1, rs232Id2
        ) VALUES (
            :id, :rolename,
            :txID1,  :txID2,  :txID3,  :txID4,
            :txID5,  :txID6,  :txID7,  :txID8,
            :txID9,  :txID10, :txID11, :txID12,
            :txID13, :txID14, :txID15, :txID16,
            :rs232Id1, :rs232Id2
        )
    )");

    // 4. ผูก (bind) ค่าแต่ละพารามิเตอร์
    query.bindValue(":id", id);
    query.bindValue(":rolename", rolename);
    for (int i = 0; i < 16; ++i) {
        query.bindValue(QString(":txID%1").arg(i + 1), txIDs.at(i));
    }
    query.bindValue(":rs232Id1", rs232Id1);
    query.bindValue(":rs232Id2", rs232Id2);

    // 5. รันคำสั่ง และเช็คผลลัพธ์
    if (!query.exec()) {
        qWarning() << "Database::insertRole: ล้มเหลวในการ INSERT ลง RoleList:"
                   << query.lastError().text();
        emit mysqlError();
        return;
    }

    qDebug() << "✅ insertRole สำเร็จ (id =" << id << ")";
    db.close();
}

void Database::deleteRole(int id)
{
    // 1. เปิดการเชื่อมต่อฐานข้อมูล
    if (!db.open()) {
        qWarning() << "Database::deleteRole: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    // 2. เตรียมคำสั่ง DELETE
    QSqlQuery query;
    query.prepare(R"(
        DELETE FROM RoleList
        WHERE id = :id
    )");
    query.bindValue(":id", id);

    // 3. รันคำสั่ง และเช็คผลลัพธ์
    if (!query.exec()) {
        qWarning() << "Database::deleteRole: ล้มเหลวในการ DELETE RoleList:"
                   << query.lastError().text();
        emit mysqlError();
        return;
    }

    qDebug() << "✅ deleteRole สำเร็จ (id =" << id << ")";
    db.close();
}

// INSERT (Create)
void Database::insertTransmitter(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid)
{
    if (!db.open()) {
        qWarning() << "Database::insertTransmitter: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        INSERT INTO TransmitterList (
            txIndex,
            maxFwdPowerWatt,
            alertFwdPowerWatt,
            warningFwdPowerWatt,
            alertRssi,
            warningRssi,
            `interval`,
            alertVSWR,
            warningVSWR,
            stationName,
            frequency,
            ipAddress,
            receive_enable,
            receive_ipaddress,
            oid
        ) VALUES (
            :txIndex,
            :maxFwdPowerWatt,
            :alertFwdPowerWatt,
            :warningFwdPowerWatt,
            :alertRssi,
            :warningRssi,
            :interval,
            :alertVSWR,
            :warningVSWR,
            :stationName,
            :frequency,
            :ipAddress,
            :receive_enable,
            :receive_ipaddress,
            :oid
        )
    )");
    query.bindValue(":txIndex",         txIndex);
    query.bindValue(":maxFwdPowerWatt", maxFwdPowerWatt);
    query.bindValue(":alertFwdPowerWatt", alertFwdPowerWatt);
    query.bindValue(":warningFwdPowerWatt", warningFwdPowerWatt);
    query.bindValue(":alertRssi", alertRssi);
    query.bindValue(":warningRssi", warningRssi);
    query.bindValue(":interval", interval);
    query.bindValue(":alertVSWR", alertVSWR);
    query.bindValue(":warningVSWR", warningVSWR);
    query.bindValue(":stationName",     stationName);
    query.bindValue(":frequency",       frequency);
    query.bindValue(":ipAddress",       ipAddress);
    query.bindValue(":receive_enable",     receive_enable);
    query.bindValue(":receive_ipaddress",  receive_ipaddress);
    query.bindValue(":oid",             oid);

    if (!query.exec()) {
        qWarning() << "Database::insertTransmitter: INSERT ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ insertTransmitter สำเร็จ (txIndex =" << txIndex << ")";
    }

    db.close();
}


// UPDATE
void Database::updateTransmitter(int txIndex, int maxFwdPowerWatt, int alertFwdPowerWatt, int warningFwdPowerWatt, double alertRssi, double warningRssi, int interval, double alertVSWR, double warningVSWR, const QString &stationName, int frequency, const QString &ipAddress, int receive_enable, const QString &receive_ipaddress, int oid)
{
    if (!db.open()) {
        qWarning() << "Database::updateTransmitter: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        UPDATE TransmitterList SET
            maxFwdPowerWatt = :maxFwdPowerWatt,
            alertFwdPowerWatt = :alertFwdPowerWatt,
            warningFwdPowerWatt = :warningFwdPowerWatt,
            alertRssi = :alertRssi,
            warningRssi = :warningRssi,
            `interval` = :interval,
            alertVSWR = :alertVSWR,
            warningVSWR = :warningVSWR,
            stationName     = :stationName,
            frequency       = :frequency,
            ipAddress       = :ipAddress,
            receive_enable     = :receive_enable,
            receive_ipaddress  = :receive_ipaddress,
            oid             = :oid
        WHERE txIndex = :txIndex
    )");
    query.bindValue(":maxFwdPowerWatt", maxFwdPowerWatt);
    query.bindValue(":alertFwdPowerWatt", alertFwdPowerWatt);
    query.bindValue(":warningFwdPowerWatt", warningFwdPowerWatt);
    query.bindValue(":alertRssi", alertRssi);
    query.bindValue(":warningRssi", warningRssi);
    query.bindValue(":interval", interval);
    query.bindValue(":alertVSWR", alertVSWR);
    query.bindValue(":warningVSWR", warningVSWR);
    query.bindValue(":stationName",     stationName);
    query.bindValue(":frequency",       frequency);
    query.bindValue(":ipAddress",       ipAddress);
    query.bindValue(":receive_enable",     receive_enable);
    query.bindValue(":receive_ipaddress",  receive_ipaddress);
    query.bindValue(":oid",             oid);
    query.bindValue(":txIndex",         txIndex);

    if (!query.exec()) {
        qWarning() << "Database::updateTransmitter: UPDATE ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ updateTransmitter สำเร็จ (txIndex =" << txIndex << ")";
    }

    db.close();
}


// DELETE
void Database::deleteTransmitter(int txIndex)
{
    if (!db.open()) {
        qWarning() << "Database::deleteTransmitter: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    qDebug() << "deleteTransmitter txIndex::" << txIndex;

    QSqlQuery query;
    query.prepare(R"(
        DELETE FROM TransmitterList
        WHERE txIndex = :txIndex
    )");
    query.bindValue(":txIndex", txIndex);

    if (!query.exec()) {
        qWarning() << "Database::deleteTransmitter: DELETE ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ deleteTransmitter สำเร็จ (txIndex =" << txIndex << ")";
    }

    db.close();
}

// INSERT (Create)
void Database::insertSystemSettings(int ntp,
                                    const QString &ntpServer,
                                    const QString &timeLocation)
{
    if (!db.open()) {
        qWarning() << "Database::insertSystemSettings: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        INSERT INTO SystemSettings (
            ntp,
            ntpServer,
            timeLocation
        ) VALUES (
            :ntp,
            :ntpServer,
            :timeLocation
        )
    )");
    query.bindValue(":ntp",          ntp);
    query.bindValue(":ntpServer",    ntpServer);
    query.bindValue(":timeLocation", timeLocation);

    if (!query.exec()) {
        qWarning() << "Database::insertSystemSettings: INSERT ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ insertSystemSettings สำเร็จ (row id =" << query.lastInsertId().toInt() << ")";
    }

    db.close();
}


// UPDATE
void Database::updateSystemSettings(int id,
                                    int ntp,
                                    const QString &ntpServer,
                                    const QString &timeLocation)
{
    if (!db.open()) {
        qWarning() << "Database::updateSystemSettings: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        UPDATE SystemSettings SET
            ntp          = :ntp,
            ntpServer    = :ntpServer,
            timeLocation = :timeLocation
        WHERE id = :id
    )");
    query.bindValue(":ntp",          ntp);
    query.bindValue(":ntpServer",    ntpServer);
    query.bindValue(":timeLocation", timeLocation);
    query.bindValue(":id",           id);

    if (!query.exec()) {
        qWarning() << "Database::updateSystemSettings: UPDATE ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ updateSystemSettings สำเร็จ (id =" << id << ")";
    }

    db.close();
}


// DELETE
void Database::deleteSystemSettings(int id)
{
    if (!db.open()) {
        qWarning() << "Database::deleteSystemSettings: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        DELETE FROM SystemSettings
        WHERE id = :id
    )");
    query.bindValue(":id", id);

    if (!query.exec()) {
        qWarning() << "Database::deleteSystemSettings: DELETE ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ deleteSystemSettings สำเร็จ (id =" << id << ")";
    }

    db.close();
}

// INSERT (Create)
void Database::insertSerialRadio(int ttyTHS1,
                                 int ttyTHS2)
{
    if (!db.open()) {
        qWarning() << "Database::insertSerialRadio: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        INSERT INTO SerialRadio (
            ttyTHS1,
            ttyTHS2
        ) VALUES (
            :ttyTHS1,
            :ttyTHS2
        )
    )");
    query.bindValue(":ttyTHS1", ttyTHS1);
    query.bindValue(":ttyTHS2", ttyTHS2);

    if (!query.exec()) {
        qWarning() << "Database::insertSerialRadio: INSERT ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ insertSerialRadio สำเร็จ (id ="
                 << query.lastInsertId().toInt() << ")";
    }

    db.close();
}


// UPDATE
void Database::updateSerialRadio(int id,
                                 int ttyTHS1,
                                 int ttyTHS2)
{
    if (!db.open()) {
        qWarning() << "Database::updateSerialRadio: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        UPDATE SerialRadio SET
            ttyTHS1 = :ttyTHS1,
            ttyTHS2 = :ttyTHS2
        WHERE id = :id
    )");
    query.bindValue(":ttyTHS1", ttyTHS1);
    query.bindValue(":ttyTHS2", ttyTHS2);
    query.bindValue(":id",      id);

    if (!query.exec()) {
        qWarning() << "Database::updateSerialRadio: UPDATE ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ updateSerialRadio สำเร็จ (id =" << id << ")";
    }

    db.close();
}


// DELETE
void Database::deleteSerialRadio(int id)
{
    if (!db.open()) {
        qWarning() << "Database::deleteSerialRadio: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        DELETE FROM SerialRadio
        WHERE id = :id
    )");
    query.bindValue(":id", id);

    if (!query.exec()) {
        qWarning() << "Database::deleteSerialRadio: DELETE ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ deleteSerialRadio สำเร็จ (id =" << id << ")";
    }

    db.close();
}

// INSERT (Create)
void Database::insertNetwork(const QString &interfaceName,
                             const QString &dhcpmethod,
                             const QString &ipaddress,
                             const QString &subnet,
                             const QString &gateway,
                             const QString &pridns,
                             const QString &secdns)
{
    if (!db.open()) {
        qWarning() << "Database::insertNetwork: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    // 1) ตรวจสอบก่อนว่า interface มีอยู่แล้วหรือไม่
    QSqlQuery checkQuery(db);
    checkQuery.prepare(R"(
        SELECT 1
        FROM Network
        WHERE interface = :interface
        LIMIT 1
    )");
    checkQuery.bindValue(":interface", interfaceName);

    if (!checkQuery.exec()) {
        qWarning() << "Database::insertNetwork: ตรวจสอบ existence ล้มเหลว:"
                   << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }
    if (checkQuery.next()) {
        // ถ้า next() คืน true แปลว่าพบแถวแล้ว
        qDebug() << "Database::insertNetwork: interface" << interfaceName << "มีอยู่แล้ว ไม่ทำการ INSERT";
        db.close();
        return;
    }

    // 2) ถ้าไม่พบจึงสั่ง INSERT
    QSqlQuery insertQuery(db);
    insertQuery.prepare(R"(
        INSERT INTO Network (
            interface,
            dhcpmethod,
            ipaddress,
            subnet,
            gateway,
            pridns,
            secdns
        ) VALUES (
            :interface,
            :dhcpmethod,
            :ipaddress,
            :subnet,
            :gateway,
            :pridns,
            :secdns
        )
    )");
    insertQuery.bindValue(":interface",  interfaceName);
    insertQuery.bindValue(":dhcpmethod", dhcpmethod);
    insertQuery.bindValue(":ipaddress",  ipaddress);
    insertQuery.bindValue(":subnet",     subnet);
    insertQuery.bindValue(":gateway",    gateway);
    insertQuery.bindValue(":pridns",     pridns);
    insertQuery.bindValue(":secdns",     secdns);

    if (!insertQuery.exec()) {
        qWarning() << "Database::insertNetwork: INSERT ล้มเหลว:"
                   << insertQuery.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ insertNetwork สำเร็จ (id ="
                 << insertQuery.lastInsertId().toInt() << ")";
    }

    db.close();
}



// UPDATE
void Database::updateNetwork(int id,
                             const QString &interfaceName,
                             const QString &dhcpmethod,
                             const QString &ipaddress,
                             const QString &subnet,
                             const QString &gateway,
                             const QString &pridns,
                             const QString &secdns)
{
    if (!db.open()) {
        qWarning() << "Database::updateNetwork: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    // ---------- 1) ตรวจสอบว่ามี id นี้อยู่หรือไม่ ----------
    bool exists = false;
    {
        QSqlQuery checkQuery(db);
        checkQuery.prepare("SELECT 1 FROM Network WHERE id = :id LIMIT 1");
        checkQuery.bindValue(":id", id);
        if (!checkQuery.exec()) {
            qWarning() << "Database::updateNetwork: ตรวจสอบ existence ล้มเหลว:"
                       << checkQuery.lastError().text();
            emit mysqlError();
            db.close();
            return;
        }
        exists = checkQuery.next(); // ถ้ามีแถว -> true
    }

    QSqlQuery query(db);
    if (exists) {
        // ---------- 2) มีอยู่แล้ว -> UPDATE ----------
        query.prepare(R"(
            UPDATE Network SET
                interface   = :interface,
                dhcpmethod  = :dhcpmethod,
                ipaddress   = :ipaddress,
                subnet      = :subnet,
                gateway     = :gateway,
                pridns      = :pridns,
                secdns      = :secdns
            WHERE id = :id
        )");
        qDebug() << "📝 ทำการ UPDATE (id =" << id << ")";
    } else {
        // ---------- 3) ไม่มี -> INSERT ----------
        query.prepare(R"(
            INSERT INTO Network
                (id, interface, dhcpmethod, ipaddress, subnet, gateway, pridns, secdns)
            VALUES
                (:id, :interface, :dhcpmethod, :ipaddress, :subnet, :gateway, :pridns, :secdns)
        )");
        qDebug() << "➕ ทำการ INSERT (id =" << id << ")";
    }

    // ---------- bind ค่าร่วม ----------
    query.bindValue(":id",          id);
    query.bindValue(":interface",   interfaceName);
    query.bindValue(":dhcpmethod",  dhcpmethod);
    query.bindValue(":ipaddress",   ipaddress);
    query.bindValue(":subnet",      subnet);
    query.bindValue(":gateway",     gateway);
    query.bindValue(":pridns",      pridns);
    query.bindValue(":secdns",      secdns);

    if (!query.exec()) {
        qWarning() << "Database::updateNetwork: SQL ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ updateNetwork สำเร็จ (id =" << id << ")";
    }

    db.close();
}


// DELETE
void Database::deleteNetwork(int id)
{
    if (!db.open()) {
        qWarning() << "Database::deleteNetwork: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare(R"(
        DELETE FROM Network
        WHERE id = :id
    )");
    query.bindValue(":id", id);

    if (!query.exec()) {
        qWarning() << "Database::deleteNetwork: DELETE ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
    } else {
        qDebug() << "✅ deleteNetwork สำเร็จ (id =" << id << ")";
    }

    db.close();
}

void Database::insertDataLogger(int txIndex, double fwdPowerWatt, double fwdPowerDB, double maxPowerWatt, double rwdPowerWatt, double rwdPowerDB, double vswr, bool connectionStatus, QString stationName, int frequency, int duration, QString startLog, QString endLog)
{
    getDataloggerCount(txIndex);
    qDebug() << "before duration" << duration;
    duration = totalCount == 0 ? 0 : duration;
    qDebug() << "after duration" << duration;

    QString query = QString("INSERT INTO datalogger (txIndex , fwdPowerWatt , fwdPowerDB , maxPowerWatt , rwdPowerWatt , rwdPowerDB , vswr , connectionStatus , stationName , frequency , duration , startLog , endLog) "
                            "VALUES (%1, %2, %3, %4, %5, %6, %7, %8, '%9', %10, %11, '%12', '%13')"
                            ).arg(txIndex).arg(fwdPowerWatt).arg(fwdPowerDB).arg(maxPowerWatt).arg(rwdPowerWatt).arg(rwdPowerDB).arg(vswr).arg(connectionStatus).arg(stationName).arg(frequency).arg(duration).arg(startLog).arg(endLog);
    qDebug() << query;
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery qry;
    qry.prepare(query);
    if (!qry.exec()){
        qWarning() << "c++: ERROR! "  << qry.lastError();
    }
    db.close();
}

void Database::updateDataLogger(int txIndex, int duration, bool state, QString endLog)
{
    // getDataloggerCount(txIndex);

    // if(totalCount == 0){
    //     return;
    // }
    // qDebug() << "in the middle";
    // if(totalCount > 0){
        getTotal(txIndex);
        if (!db.open())
        {
            qWarning() << "c++: ERROR! "  << "database error! database can not open.";
            emit mysqlError();
            return;
        }
        qDebug() << "updateDataLogger totalCount > 0 txIndex:" << txIndex;
        QString query2 = QString("UPDATE datalogger set duration = %1, endLog = '%2' "
                                 "WHERE id = %3"
                                 ).arg(0).arg(endLog).arg(totalCountMax);
        QSqlQuery qry2;
        qry2.prepare(query2);
        if (!qry2.exec()){
            qWarning() << "c++: ERROR! "  << qry2.lastError();
        }
    // }

    // if(totalCount > 1){
    //     if(state == true){
    //         getTxIDOnline(txIndex);
    //         if(!db.isOpen()){
    //             if (!db.open())
    //             {
    //                 qWarning() << "c++: ERROR! "  << "database error! database can not open.";
    //                 emit mysqlError();
    //                 return;
    //             }
    //         }
    //         qDebug() << "updateDataLogger totalCount > 1 txIndex:" << txIndex << " prevId:" << prevId << " duration:" << duration;
    //         QString query = QString("UPDATE datalogger set txIndex = %1, duration = %2, endLog = '%3' "
    //                                 "WHERE id = %4"
    //                                 ).arg(txIndex).arg(duration).arg(endLog).arg(prevId);
    //         QSqlQuery qry;
    //         qDebug() << "query:" << query;
    //         qry.prepare(query);
    //         if (!qry.exec()){
    //             qWarning() << "c++: ERROR! "  << qry.lastError();
    //         }
    //     }
    //     else{
    //         getTxID(txIndex);
    //         if(!db.isOpen()){
    //             if (!db.open())
    //             {
    //                 qWarning() << "c++: ERROR! "  << "database error! database can not open.";
    //                 emit mysqlError();
    //                 return;
    //             }
    //         }
    //         qDebug() << "updateDataLogger totalCount > 1 txIndex:" << txIndex << " prevId:" << prevId << " duration:" << duration;
    //         QString query = QString("UPDATE datalogger set txIndex = %1, duration = %2, endLog = '%3' "
    //                                 "WHERE id = %4"
    //                                 ).arg(txIndex).arg(duration).arg(endLog).arg(prevId);
    //         QSqlQuery qry;
    //         qDebug() << "query:" << query;
    //         qry.prepare(query);
    //         if (!qry.exec()){
    //             qWarning() << "c++: ERROR! "  << qry.lastError();
    //         }
    //     }
    // }

    db.close();
}

void Database::getTotal(){
    if (!db.open()) {
        qWarning() << "Database open error";
        return;
    }

    QSqlQuery query;
    query.prepare(" SELECT COUNT(*) AS total_count FROM datalogger;");

    if (query.exec()) {
        if (query.next()) {
            totalCount = query.value("id").toInt();
            qDebug() << "totalCount" << ":" << totalCount;
        } else {
            totalCount = -1;
            qDebug() << "No rows found for totalCount" << totalCount;
        }
    } else {
        qDebug() << "Query error:" << query.lastError().text();
    }

    db.close();
}

void Database::getTotal(int txIndex){
    if (!db.open()) {
        qWarning() << "Database open error";
        return;
    }
    QSqlQuery query;
    query.prepare("SELECT id FROM datalogger WHERE txIndex = :txIndex ORDER BY id DESC LIMIT 1 OFFSET 0;");
    query.bindValue(":txIndex", txIndex);


    if (query.exec()) {
        if (query.next()) {
            totalCountMax = query.value("id").toInt();
            qDebug() << "Latest id for txIndex" << txIndex << ":" << totalCountMax;
        } else {
            totalCountMax = -1;
            qDebug() << "No rows found for txIndex" << txIndex;
        }
    } else {
        qDebug() << "Query error:" << query.lastError().text();
    }

    db.close();
}

void Database::getDataloggerCount(int txIndex)
{
    if (!db.open()) {
        qWarning() << "Database open error";
        return;
    }

    QSqlQuery query;
    query.prepare("SELECT COUNT(*) AS total_count FROM datalogger WHERE txIndex = :txIndex;");
    query.bindValue(":txIndex", txIndex);

    if (query.exec()) {
        if (query.next()) {
            totalCount = query.value("total_count").toInt();
            qDebug() << "Total count for txIndex" << txIndex << ":" << totalCount;
        }
    } else {
        qDebug() << "Query error:" << query.lastError().text();
    }
    qDebug() << "getDataloggerCount end:::" << totalCount;
    db.close();
}

void Database::getTxID(int txIndex){
    if (!db.open()) {
        qWarning() << "Database open error";
        return;
    }

    QSqlQuery query;
    query.prepare("SELECT id FROM datalogger WHERE duration = 0  AND connectionStatus = 1 AND txIndex = :txIndex;");
    // query.prepare("SELECT id FROM datalogger WHERE txIndex = :txIndex ORDER BY id DESC LIMIT 1 OFFSET 1;");
    query.bindValue(":txIndex", txIndex);

    if (query.exec()) {
        while (query.next()) {
            prevId = query.value("id").toInt();
            qDebug() << "id:" << prevId;
        }
    } else {
        qWarning() << "Query error:" << query.lastError().text();
    }

    db.close();
}

void Database::getTxIDOnline(int txIndex){
    if (!db.open()) {
        qWarning() << "Database open error";
        return;
    }

    QSqlQuery query;
    query.prepare("SELECT id FROM datalogger WHERE duration = 0  AND connectionStatus = 0 AND txIndex = :txIndex;");
    // query.prepare("SELECT id FROM datalogger WHERE txIndex = :txIndex ORDER BY id DESC LIMIT 1 OFFSET 1;");
    query.bindValue(":txIndex", txIndex);

    if (query.exec()) {
        while (query.next()) {
            prevId = query.value("id").toInt();
            qDebug() << "id:" << prevId;
        }
    } else {
        qWarning() << "Query error:" << query.lastError().text();
    }

    db.close();
}

void Database::createScreenBlank(){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    QString sql = R"(
        CREATE TABLE IF NOT EXISTS settings (
            id INT AUTO_INCREMENT PRIMARY KEY,
            ScreenBlank INT NOT NULL
        )
    )";

    if (!query.exec(sql)) {
        qDebug() << "Create table failed:" << query.lastError().text();
        return;
    }

    qDebug() << "Table 'settings' created (or already existed).";

    // ตรวจสอบว่ามีข้อมูลอยู่แล้วหรือยัง
    if (!query.exec("SELECT COUNT(*) FROM settings")) {
        qDebug() << "Failed to count settings rows:" << query.lastError().text();
        return;
    }

    if (query.next()) {
        int count = query.value(0).toInt();
        if (count == 0) {
            // ยังไม่มีข้อมูล — insert ครั้งแรก
            QSqlQuery insertQuery;
            insertQuery.prepare("INSERT INTO settings (ScreenBlank) VALUES (:screenBlank)");
            insertQuery.bindValue(":screenBlank", 0);  // ค่าเริ่มต้น

            if (!insertQuery.exec()) {
                qDebug() << "Initial insert failed:" << insertQuery.lastError().text();
                return;
            }

            qDebug() << "Inserted initial row into settings.";
        } else {
            qDebug() << "Initial data already exists.";
        }
    }

    db.close();
}

void Database::updateScreenBlank(int newValue) {
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery query;
    query.prepare("UPDATE settings SET ScreenBlank = :value ORDER BY id ASC LIMIT 1");
    query.bindValue(":value", newValue);

    if (!query.exec()) {
        qDebug() << "Update failed:" << query.lastError().text();
        return;
    }

    if (query.numRowsAffected() == 0) {
        qDebug() << "No rows updated. Table might be empty.";
        return;
    }

    qDebug() << "First row ScreenBlank updated to" << newValue;

    db.close();

    getScreenBlank();
}

void Database::getScreenBlank() {
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    qDebug() << "getScreenBlank";
    QSqlQuery query;
    QString sql = "SELECT ScreenBlank FROM settings ORDER BY id ASC LIMIT 1";

    if (!query.exec(sql)) {
        qDebug() << "Select failed:" << query.lastError().text();
        return; // หรือค่าที่แสดงว่า error
    }

    if (query.next()) {
        int value = query.value(0).toInt();
        emit indexScreenBlank(value);
        qDebug() << "Current ScreenBlank =" << value;
    } else {
        qDebug() << "No rows found in settings table.";
        return; // หรือค่าที่แสดงว่าไม่มีข้อมูล
    }

    db.close();
}

void Database::getLogoutTimer(){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    qDebug() << "getLogoutTimer";
    QSqlQuery query;
    QString sql = "SELECT logout FROM LogoutTimer";

    if (!query.exec(sql)) {
        qDebug() << "Select failed:" << query.lastError().text();
        return; // หรือค่าที่แสดงว่า error
    }

    if (query.next()) {
        int value = query.value(0).toInt();
        emit logoutTimeSignal(value);
        qDebug() << "Current LogoutTimer =" << value;
    } else {
        qDebug() << "No rows found in settings table.";
        return; // หรือค่าที่แสดงว่าไม่มีข้อมูล
    }

    db.close();
}

void Database::createOidCommand(){
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    // สร้างตาราง listOidCommand
    QSqlQuery query;
    QString createTable = R"(
    CREATE TABLE IF NOT EXISTS listOidCommand (
            id INT PRIMARY KEY,
            name VARCHAR(50) NOT NULL,
            freq VARCHAR(50),
            rssi VARCHAR(50)
        )
    )";

    if (!query.exec(createTable)) {
        qCritical() << "Failed to create table:" << query.lastError().text();
        return;
    } else {
        qDebug() << "Table listOidCommand created successfully.";
    }

    db.close();
}

void Database::insertOidCommand(int id,QString name, QString freq, QString rssi){
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    QSqlQuery insertQuery(db);
    insertQuery.prepare(R"(
            INSERT INTO listOidCommand (id, name, freq, rssi) VALUES (:id, :name, :freq, :rssi)
        )");
    insertQuery.bindValue(":id", id);
    insertQuery.bindValue(":name", name);
    insertQuery.bindValue(":freq", freq);
    insertQuery.bindValue(":rssi", rssi);
    OidCommand oid;
    if (!insertQuery.exec()) {
        qWarning() << "[Insert Failed]" << insertQuery.lastError().text();
    } else {
        oid.id = id;
        oid.freq = freq;
        oid.name = name;
        oid.rssi = rssi;
        oid.visible = 1;
        oidList.append(oid);
        emit updateDataSlot(oid, id);
        qDebug() << "[Inserted]" << name;
    }

    db.close();
}

void Database::updateOidCommand(int id, QString name, QString freq, QString rssi){
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    QSqlQuery updateQuery(db);
    updateQuery.prepare(R"(
            UPDATE listOidCommand SET name = :name, freq = :freq, rssi = :rssi WHERE id = :id
        )");
    updateQuery.bindValue(":id", id);
    updateQuery.bindValue(":freq", freq);
    updateQuery.bindValue(":rssi", rssi);
    updateQuery.bindValue(":name", name);
    if (!updateQuery.exec()) {
        qWarning() << "[Update Failed]" << updateQuery.lastError().text();
    } else {
        qDebug() << "[Updated]" << name;
        for (OidCommand &item : oidList) {
            if (item.id == id) {
                item.name = name;
                item.freq = freq;
                item.rssi = rssi;
                item.visible = 1;
                emit updateDataSlot(item, id);
                break;
            }
        }
    }

    db.close();
}

void Database::selectOidCommands(){
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    QSqlQuery query(db);
    if (!query.exec("SELECT id, name, freq, rssi FROM listOidCommand")) {
        qWarning() << "[selectAllOidCommands] Query failed:" << query.lastError().text();
        return;
    }
    OidCommand oid;
    while (query.next()) {
        oid.id = query.value(0).toInt();     // id
        oid.name = query.value(1).toString();   // name
        oid.freq = query.value(2).toString();   // freq
        oid.rssi = query.value(3).toString();   // rssi
        oid.visible = 1;   // rssi
        oidList.append(oid);
    }

    emit appendOidList(oidList);
    db.close();
}

void Database::deleteOidCommandById(int id)
{
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    QSqlQuery deleteQuery(db);
    deleteQuery.prepare("DELETE FROM listOidCommand WHERE id = :id");
    deleteQuery.bindValue(":id", id);

    if (!deleteQuery.exec()) {
        qWarning() << "[Delete Failed]" << deleteQuery.lastError().text();
    } else {
        qDebug() << "[Deleted by id]" << id;
        for (OidCommand &item : oidList) {
            if (item.id == id) {
                item.visible = 0;
                emit deleteOidCommand(item,id);
                break;
            }
        }
    }

    db.close();
}

void Database::insertPwdMonitor(QString pwd){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery checkQuery(db);
    if (!checkQuery.exec("SELECT COUNT(*) FROM PwdMonitor")) {
        qWarning() << "Check query failed:" << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool hasData = false;
    if (checkQuery.next()) {
        hasData = (checkQuery.value(0).toInt() > 0);
    }

    if (!hasData) {
        QSqlQuery insertQuery(db);
        insertQuery.prepare("INSERT INTO PwdMonitor (pwd) VALUES (:pwd)");
        insertQuery.bindValue(":pwd", pwd);
        if (!insertQuery.exec()) {
            qWarning() << "Insert failed:" << insertQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Inserted new PwdMonitor with pwd =" << pwd;
    }
    db.close();
}
void Database::updatePwdMonitor(QString pwd){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! " << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery checkQuery(db);
    if (!checkQuery.exec("SELECT COUNT(*) FROM PwdMonitor")) {
        qWarning() << "Check query failed:" << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool hasData = false;
    if (checkQuery.next()) {
        hasData = (checkQuery.value(0).toInt() > 0);
    }

    if (!hasData) {
        QSqlQuery insertQuery(db);
        insertQuery.prepare("INSERT INTO PwdMonitor (pwd) VALUES (:pwd)");
        insertQuery.bindValue(":pwd", pwd);
        if (!insertQuery.exec()) {
            qWarning() << "Insert failed:" << insertQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Inserted new PwdMonitor with pwd =" << pwd;
    }
    else {
        QSqlQuery updateQuery(db);
        updateQuery.prepare("UPDATE PwdMonitor SET pwd = :pwd");
        updateQuery.bindValue(":pwd", pwd);
        if (!updateQuery.exec()) {
            qWarning() << "Update failed:" << updateQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Updated PwdMonitor to" << pwd;
    }

    db.close();

    emit pwdMonitorSignal(pwd);
}
void Database::deletePwdMonitor(){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery query(QSqlDatabase::database());
    if (!query.exec("DELETE FROM PwdMonitor")) {
        qDebug() << "PwdMonitor failed:" << query.lastError().text();
    } else {
        qDebug() << "All PwdMonitor rows deleted.";
    }
    db.close();
}

void Database::insertLogoutTimer(int logout){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery checkQuery(db);
    if (!checkQuery.exec("SELECT COUNT(*) FROM LogoutTimer")) {
        qWarning() << "Check query failed:" << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool hasData = false;
    if (checkQuery.next()) {
        hasData = (checkQuery.value(0).toInt() > 0);
    }

    if (!hasData) {
        QSqlQuery insertQuery(db);
        insertQuery.prepare("INSERT INTO LogoutTimer (logout) VALUES (:logout)");
        insertQuery.bindValue(":logout", logout);
        if (!insertQuery.exec()) {
            qWarning() << "Insert failed:" << insertQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Inserted new LogoutTimer with logout =" << logout;
    }
    db.close();
}
void Database::updateLogoutTimer(int logout){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! " << "database error! database can not open.";
        emit mysqlError();
        return;
    }

    QSqlQuery checkQuery(db);
    if (!checkQuery.exec("SELECT COUNT(*) FROM LogoutTimer")) {
        qWarning() << "Check query failed:" << checkQuery.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool hasData = false;
    if (checkQuery.next()) {
        hasData = (checkQuery.value(0).toInt() > 0);
    }

    if (!hasData) {
        QSqlQuery insertQuery(db);
        insertQuery.prepare("INSERT INTO LogoutTimer (logout) VALUES (:logout)");
        insertQuery.bindValue(":logout", logout);
        if (!insertQuery.exec()) {
            qWarning() << "Insert failed:" << insertQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Inserted new LogoutTimer with logout =" << logout;
    }
    else {
        QSqlQuery updateQuery(db);
        updateQuery.prepare("UPDATE LogoutTimer SET logout = :logout");
        updateQuery.bindValue(":logout", logout);
        if (!updateQuery.exec()) {
            qWarning() << "Update failed:" << updateQuery.lastError().text();
            db.close();
            return;
        }
        qDebug() << "Updated LogoutTimer to" << logout;
    }

    db.close();

    getLogoutTimer();
}
void Database::deleteLogoutTimer(){
    if (!db.open())
    {
        qWarning() << "c++: ERROR! "  << "database error! database can not open.";
        emit mysqlError();
        return;
    }
    QSqlQuery query(QSqlDatabase::database());
    if (!query.exec("DELETE FROM LogoutTimer")) {
        qDebug() << "LogoutTimer failed:" << query.lastError().text();
    } else {
        qDebug() << "All LogoutTimer rows deleted.";
    }
    db.close();
}
