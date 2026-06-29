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
    QString jsonPath = QDir::homePath() + "/.config/listOid/oid_profiles.json";
    if (!exportOidCommandToJson(jsonPath)) {
        qWarning() << "Insert succeeded, but JSON export failed.";
    }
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

bool Database::ensureColumnExists(const QString &tableName, const QString &columnName, const QString &definition)
{
    if (!db.isOpen()) {
        qWarning() << "Database::ensureColumnExists: database is not open";
        return false;
    }

    QSqlQuery check(db);
    check.prepare(QString("SHOW COLUMNS FROM `%1` LIKE :columnName").arg(tableName));
    check.bindValue(":columnName", columnName);

    if (!check.exec()) {
        qWarning() << "Failed to check column"
                   << tableName << columnName
                   << check.lastError().text();
        return false;
    }

    if (check.next()) {
        return true;
    }

    QSqlQuery alter(db);
    const QString sql = QString("ALTER TABLE `%1` ADD COLUMN `%2` %3")
                            .arg(tableName, columnName, definition);

    if (!alter.exec(sql)) {
        qWarning() << "Failed to add column"
                   << tableName << columnName
                   << alter.lastError().text();
        return false;
    }

    qDebug() << "Added column" << tableName << columnName;
    return true;
}

int Database::nextTransmitterWebIndex()
{
    QSqlQuery query(db);

    if (!query.exec("SELECT COUNT(*) AS total FROM TransmitterList")) {
        qWarning() << "Database::nextTransmitterWebIndex: COUNT failed:"
                   << query.lastError().text();
        return 1;
    }

    if (query.next()) {
        return query.value("total").toInt() + 1;
    }

    return 1;
}

void Database::normalizeTransmitterWebIndex()
{
    if (!db.isOpen()) {
        qWarning() << "Database::normalizeTransmitterWebIndex: database is not open";
        return;
    }

    QSqlQuery select(db);
    if (!select.exec(R"(
        SELECT txIndex
        FROM TransmitterList
        ORDER BY
            CASE WHEN webIndex IS NULL OR webIndex <= 0 THEN 1 ELSE 0 END,
            webIndex ASC,
            txIndex ASC
    )")) {
        qWarning() << "Database::normalizeTransmitterWebIndex: SELECT failed:"
                   << select.lastError().text();
        return;
    }

    QList<int> txIndexes;
    while (select.next()) {
        txIndexes.append(select.value("txIndex").toInt());
    }

    for (int i = 0; i < txIndexes.size(); ++i) {
        QSqlQuery update(db);
        update.prepare(R"(
            UPDATE TransmitterList
            SET webIndex = :webIndex
            WHERE txIndex = :txIndex
        )");
        update.bindValue(":webIndex", i + 1);
        update.bindValue(":txIndex", txIndexes.at(i));

        if (!update.exec()) {
            qWarning() << "Database::normalizeTransmitterWebIndex: UPDATE failed:"
                       << "txIndex" << txIndexes.at(i)
                       << update.lastError().text();
        }
    }

    qDebug() << "Normalized TransmitterList.webIndex count =" << txIndexes.size();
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
            int select         = query.value("selectNetwork").toInt();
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
    if (query.exec("SELECT * FROM TransmitterList ORDER BY webIndex ASC, txIndex ASC")) {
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
    query.prepare("INSERT INTO NetworkSelected (selectNetwork, name) VALUES (:select, :name)");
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
        "webIndex INT,"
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

    QString createDatalogger =
        "CREATE TABLE IF NOT EXISTS datalogger ("
        "id INT AUTO_INCREMENT PRIMARY KEY,"
        "txIndex INT,"
        "webIndex INT,"
        "site VARCHAR(255),"
        "fwdPowerWatt DOUBLE,"
        "fwdPowerDB DOUBLE,"
        "maxPowerWatt DOUBLE,"
        "rwdPowerWatt DOUBLE,"
        "rwdPowerDB DOUBLE,"
        "vswr DOUBLE,"
        "rssi DOUBLE,"
        "thresholdWatt DOUBLE,"
        "connectionStatus TINYINT(1),"
        "stationName VARCHAR(255),"
        "frequency INT,"
        "duration INT,"
        "startLog DATETIME,"
        "endLog DATETIME"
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
        createLogoutTimer,
        createDatalogger
    };

    for (const QString &sql : tableQueries) {
        if (!query.exec(sql)) {
            qDebug() << "Failed to create table:" << query.lastError().text();
        } else {
            qDebug() << "Table created successfully.";
        }
    }

    // Schema migration guard for devices that already have an older datalogger table.
    // CREATE TABLE IF NOT EXISTS will not add new columns to an existing table,
    // so we must add missing datalogger columns explicitly.
    auto ensureDataloggerColumn = [&](const QString &columnName, const QString &definition) {
        QSqlQuery check(db);
        check.prepare("SHOW COLUMNS FROM datalogger LIKE :columnName");
        check.bindValue(":columnName", columnName);

        if (!check.exec()) {
            qWarning() << "Failed to check datalogger column"
                       << columnName
                       << check.lastError().text();
            return;
        }

        if (!check.next()) {
            QSqlQuery alter(db);
            const QString sql = QString("ALTER TABLE datalogger ADD COLUMN %1 %2")
                                    .arg(columnName, definition);

            if (!alter.exec(sql)) {
                qWarning() << "Failed to add datalogger column"
                           << columnName
                           << alter.lastError().text();
            } else {
                qDebug() << "Added datalogger column" << columnName;
            }
        }
    };

    ensureDataloggerColumn("webIndex", "INT NULL AFTER txIndex");
    ensureDataloggerColumn("site", "VARCHAR(255) NULL AFTER webIndex");
    ensureDataloggerColumn("rssi", "DOUBLE NULL AFTER vswr");
    ensureDataloggerColumn("thresholdWatt", "DOUBLE NULL AFTER rssi");

    // TransmitterList schema migration guard must run BEFORE datalogger backfill.
    // Older devices may not have TransmitterList.webIndex yet; if we backfill
    // datalogger first, the UPDATE JOIN can fail because tx.webIndex does not exist.
    ensureColumnExists("TransmitterList", "webIndex", "INT NULL AFTER `txIndex`");
    normalizeTransmitterWebIndex();

    // Backfill old datalogger rows so the web log page can display the correct
    // device number without using datalogger.id/databaseId as the display index.
    {
        QSqlQuery backfill(db);
        if (!backfill.exec(R"(
            UPDATE datalogger dl
            JOIN TransmitterList tx ON tx.txIndex = dl.txIndex
            SET dl.webIndex = tx.webIndex
            WHERE (dl.webIndex IS NULL OR dl.webIndex <= 0)
              AND tx.webIndex IS NOT NULL
              AND tx.webIndex > 0
        )")) {
            qWarning() << "Failed to backfill datalogger.webIndex:"
                       << backfill.lastError().text();
        }
    }

    // Backfill historical metadata that was previously inserted from the wrong
    // caller-side transmitter object. This fixes old rows such as multiple txIndex
    // values all showing the same stationName/frequency/threshold.
    {
        QSqlQuery backfillMeta(db);
        if (!backfillMeta.exec(R"(
            UPDATE datalogger dl
            JOIN TransmitterList tx ON tx.txIndex = dl.txIndex
            SET
                dl.stationName = tx.stationName,
                dl.frequency =
                    CASE
                        WHEN CAST(tx.frequency AS DECIMAL(18,6)) > 0
                         AND CAST(tx.frequency AS DECIMAL(18,6)) < 1000000
                        THEN ROUND(CAST(tx.frequency AS DECIMAL(18,6)) * 1000000)
                        ELSE ROUND(CAST(tx.frequency AS DECIMAL(18,6)))
                    END,
                dl.maxPowerWatt = tx.maxFwdPowerWatt,
                dl.thresholdWatt = tx.alertFwdPowerWatt
            WHERE tx.stationName IS NOT NULL
              AND tx.stationName <> ''
        )")) {
            qWarning() << "Failed to backfill datalogger metadata:"
                       << backfillMeta.lastError().text();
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

void Database::selectTransmitter()
{
    if (!db.open()) {
        qWarning() << "Database::selectTransmitter: ไม่สามารถเปิดฐานข้อมูลได้!";
        emit mysqlError();
        return;
    }

    QSqlQuery query(db);
    query.prepare(R"(
        SELECT
            txIndex,
            webIndex,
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
        FROM TransmitterList
        ORDER BY webIndex ASC, txIndex ASC
    )");

    if (!query.exec()) {
        qWarning() << "Database::selectTransmitter: SELECT ล้มเหลว:" << query.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    while (query.next()) {
        int txIndex                 = query.value("txIndex").toInt();
        int maxFwdPowerWatt         = query.value("maxFwdPowerWatt").toInt();
        int alertFwdPowerWatt       = query.value("alertFwdPowerWatt").toInt();
        int warningFwdPowerWatt     = query.value("warningFwdPowerWatt").toInt();
        double alertRssi            = query.value("alertRssi").toDouble();
        double warningRssi          = query.value("warningRssi").toDouble();
        int interval                = query.value("interval").toInt();
        double alertVSWR            = query.value("alertVSWR").toDouble();
        double warningVSWR          = query.value("warningVSWR").toDouble();
        QString stationName         = query.value("stationName").toString();
        int frequency               = query.value("frequency").toInt();
        QString ipAddress           = query.value("ipAddress").toString();
        int receive_enable          = query.value("receive_enable").toInt();
        QString receive_ipaddress   = query.value("receive_ipaddress").toString();
        int oid                     = query.value("oid").toInt();

        qDebug() << "selectTransmitter =>"
                 << "txIndex:" << txIndex
                 << "stationName:" << stationName
                 << "frequency:" << frequency
                 << "ipAddress:" << ipAddress;

        emit initTransmitteVal(txIndex,
                               maxFwdPowerWatt,
                               alertFwdPowerWatt,
                               warningFwdPowerWatt,
                               alertRssi,
                               warningRssi,
                               interval,
                               alertVSWR,
                               warningVSWR,
                               stationName,
                               frequency,
                               ipAddress,
                               receive_enable,
                               receive_ipaddress,
                               oid);
        // emit updateTransmitterSignal(txIndex,
        //                              maxFwdPowerWatt,
        //                              alertFwdPowerWatt,
        //                              warningFwdPowerWatt,
        //                              alertRssi,
        //                              warningRssi,
        //                              interval,
        //                              alertVSWR,
        //                              warningVSWR,
        //                              stationName,
        //                              frequency,
        //                              ipAddress,
        //                              receive_enable,
        //                              receive_ipaddress,
        //                              oid);
    }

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

    ensureColumnExists("TransmitterList", "webIndex", "INT NULL AFTER `txIndex`");
    normalizeTransmitterWebIndex();
    const int webIndex = nextTransmitterWebIndex();

    QSqlQuery query;
    query.prepare(R"(
        INSERT INTO TransmitterList (
            txIndex,
            webIndex,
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
            :webIndex,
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
    query.bindValue(":webIndex",        webIndex);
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
        normalizeTransmitterWebIndex();
        qDebug() << "✅ insertTransmitter สำเร็จ (txIndex =" << txIndex
                 << ", webIndex =" << webIndex << ")";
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
        normalizeTransmitterWebIndex();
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

    // 1) ตรวจสอบว่ามี row นี้อยู่หรือยัง
    query.prepare("SELECT COUNT(*) FROM SystemSettings WHERE id = :id");
    query.bindValue(":id", id);

    if (!query.exec()) {
        qWarning() << "Database::updateSystemSettings: SELECT ล้มเหลว:"
                   << query.lastError().text();
        emit mysqlError();
        db.close();
        return;
    }

    bool needInsert = true;
    if (query.next()) {
        needInsert = (query.value(0).toInt() == 0);
    }

    if (needInsert) {
        // 2) INSERT ถ้ายังไม่มี
        QSqlQuery insertQuery;
        insertQuery.prepare(R"(
            INSERT INTO SystemSettings (id, ntp, ntpServer, timeLocation)
            VALUES (:id, :ntp, :ntpServer, :timeLocation)
        )");
        insertQuery.bindValue(":id",           id);
        insertQuery.bindValue(":ntp",          ntp);
        insertQuery.bindValue(":ntpServer",    ntpServer);
        insertQuery.bindValue(":timeLocation", timeLocation);

        if (!insertQuery.exec()) {
            qWarning() << "Database::updateSystemSettings: INSERT ล้มเหลว:"
                       << insertQuery.lastError().text();
            emit mysqlError();
            db.close();
            return;
        } else {
            qDebug() << "✅ insertSystemSettings สำเร็จ (id =" << id << ")";
        }
    } else {
        // 3) UPDATE ถ้ามีแล้ว
        QSqlQuery updateQuery;
        updateQuery.prepare(R"(
            UPDATE SystemSettings SET
                ntp          = :ntp,
                ntpServer    = :ntpServer,
                timeLocation = :timeLocation
            WHERE id = :id
        )");
        updateQuery.bindValue(":ntp",          ntp);
        updateQuery.bindValue(":ntpServer",    ntpServer);
        updateQuery.bindValue(":timeLocation", timeLocation);
        updateQuery.bindValue(":id",           id);

        if (!updateQuery.exec()) {
            qWarning() << "Database::updateSystemSettings: UPDATE ล้มเหลว:"
                       << updateQuery.lastError().text();
            emit mysqlError();
        } else {
            qDebug() << "✅ updateSystemSettings สำเร็จ (id =" << id << ")";
        }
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

void Database::insertDataLogger(int txIndex,
                                const QString &site,
                                double fwdPowerWatt,
                                double fwdPowerDB,
                                double maxPowerWatt,
                                double rwdPowerWatt,
                                double rwdPowerDB,
                                double vswr,
                                double rssi,
                                double thresholdWatt,
                                bool connectionStatus,
                                QString stationName,
                                int frequency,
                                int duration,
                                QString startLog,
                                QString endLog)
{
    getDataloggerCount(txIndex);

    duration = totalCount == 0 ? 0 : duration;

    if (!db.open())
    {
        qWarning() << "c++: ERROR! database error! database can not open.";
        emit mysqlError();
        return;
    }

    // Make sure old devices also have datalogger.webIndex.
    ensureColumnExists("datalogger", "webIndex", "INT NULL AFTER `txIndex`");

    int resolvedWebIndex = 0;
    QString resolvedStationName = stationName;
    int resolvedFrequency = frequency;
    double resolvedMaxPowerWatt = maxPowerWatt;
    double resolvedThresholdWatt = thresholdWatt;

    /*
     * Important:
     * txIndex is the real transmitter identity.
     * TransmitterList is the master table for device metadata.
     * datalogger should store a snapshot copied from TransmitterList at insert time.
     */
    QSqlQuery txCfg(db);
    txCfg.prepare(R"(
        SELECT
            webIndex,
            stationName,
            frequency,
            maxFwdPowerWatt,
            alertFwdPowerWatt
        FROM TransmitterList
        WHERE txIndex = :txIndex
        LIMIT 1
    )");
    txCfg.bindValue(":txIndex", txIndex);

    if (txCfg.exec() && txCfg.next()) {
        const int dbWebIndex = txCfg.value("webIndex").toInt();
        const QString dbStationName = txCfg.value("stationName").toString().trimmed();
        const double dbFrequencyRaw = txCfg.value("frequency").toDouble();
        const double dbMaxPowerWatt = txCfg.value("maxFwdPowerWatt").toDouble();
        const double dbAlertPowerWatt = txCfg.value("alertFwdPowerWatt").toDouble();

        if (dbWebIndex > 0) {
            resolvedWebIndex = dbWebIndex;
        }

        if (!dbStationName.isEmpty()) {
            resolvedStationName = dbStationName;
        }

        if (dbFrequencyRaw > 0) {
            // Support both Hz and MHz stored in TransmitterList.
            // Example: 278600000 stays 278600000.
            // Example: 278.6 becomes 278600000.
            resolvedFrequency = dbFrequencyRaw < 1000000.0
                                    ? qRound(dbFrequencyRaw * 1000000.0)
                                    : qRound(dbFrequencyRaw);
        }

        if (dbMaxPowerWatt > 0) {
            resolvedMaxPowerWatt = dbMaxPowerWatt;
        }

        if (dbAlertPowerWatt > 0) {
            resolvedThresholdWatt = dbAlertPowerWatt;
        }
    } else {
        qWarning() << "Database::insertDataLogger: cannot resolve TransmitterList metadata for txIndex"
                   << txIndex
                   << txCfg.lastError().text();
    }

    qDebug() << "[DATALOG INSERT RESOLVED]"
             << "txIndex =" << txIndex
             << "webIndex =" << resolvedWebIndex
             << "site =" << site
             << "station =" << resolvedStationName
             << "frequency =" << resolvedFrequency
             << "maxPower =" << resolvedMaxPowerWatt
             << "threshold =" << resolvedThresholdWatt
             << "callerStation =" << stationName
             << "callerFrequency =" << frequency;

    QSqlQuery qry(db);
    qry.prepare(R"(
        INSERT INTO datalogger (
            txIndex,
            webIndex,
            site,
            fwdPowerWatt,
            fwdPowerDB,
            maxPowerWatt,
            rwdPowerWatt,
            rwdPowerDB,
            vswr,
            rssi,
            thresholdWatt,
            connectionStatus,
            stationName,
            frequency,
            duration,
            startLog,
            endLog
        ) VALUES (
            :txIndex,
            :webIndex,
            :site,
            :fwdPowerWatt,
            :fwdPowerDB,
            :maxPowerWatt,
            :rwdPowerWatt,
            :rwdPowerDB,
            :vswr,
            :rssi,
            :thresholdWatt,
            :connectionStatus,
            :stationName,
            :frequency,
            :duration,
            :startLog,
            :endLog
        )
    )");

    qry.bindValue(":txIndex", txIndex);
    qry.bindValue(":webIndex", resolvedWebIndex);
    qry.bindValue(":site", site);
    qry.bindValue(":fwdPowerWatt", fwdPowerWatt);
    qry.bindValue(":fwdPowerDB", fwdPowerDB);
    qry.bindValue(":maxPowerWatt", resolvedMaxPowerWatt);
    qry.bindValue(":rwdPowerWatt", rwdPowerWatt);
    qry.bindValue(":rwdPowerDB", rwdPowerDB);
    qry.bindValue(":vswr", vswr);
    qry.bindValue(":rssi", rssi);
    qry.bindValue(":thresholdWatt", resolvedThresholdWatt);
    qry.bindValue(":connectionStatus", connectionStatus);
    qry.bindValue(":stationName", resolvedStationName);
    qry.bindValue(":frequency", resolvedFrequency);
    qry.bindValue(":duration", duration);
    qry.bindValue(":startLog", startLog);
    qry.bindValue(":endLog", endLog);

    if (!qry.exec()) {
        qWarning() << "Database::insertDataLogger INSERT failed:" << qry.lastError();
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

    QSqlQuery qry2(db);
    qry2.prepare("UPDATE datalogger SET duration = :duration, endLog = :endLog WHERE id = :id");
    qry2.bindValue(":duration", duration);
    qry2.bindValue(":endLog", endLog);
    qry2.bindValue(":id", totalCountMax);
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
            totalCount = query.value("total_count").toInt();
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

void Database::createOidCommand()
{
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    QSqlQuery query(db);

    // ตรวจสอบว่า table มีอยู่หรือยัง (MySQL / MariaDB)
    QSqlQuery checkQuery(db);
    checkQuery.prepare(R"(
        SELECT COUNT(*)
        FROM information_schema.tables
        WHERE table_schema = DATABASE()
          AND table_name = 'listOidCommand'
    )");

    if (!checkQuery.exec()) {
        qCritical() << "Failed to check table existence:" << checkQuery.lastError().text();
        db.close();
        return;
    }

    bool tableExists = false;
    if (checkQuery.next()) {
        tableExists = (checkQuery.value(0).toInt() > 0);
    }

    if (tableExists) {
        qDebug() << "Table listOidCommand already exists. Checking columns...";

        QSqlRecord record = db.record("listOidCommand");

        struct ColDef {
            QString name;
            QString type;
        };

        QList<ColDef> requiredCols = {
            {"hasRxRadio",    "BOOLEAN NOT NULL DEFAULT 0"},
            {"ip",            "VARCHAR(50)"},
            {"oidFrequency",  "VARCHAR(100)"},
            {"oidRssi",       "VARCHAR(100)"},
            {"oidStatus",     "VARCHAR(100)"},
            {"oidSqlLevel",   "VARCHAR(100)"},
            {"snmpCommunity", "VARCHAR(100) DEFAULT 'public'"},
            {"snmpPort",      "VARCHAR(10) DEFAULT '161'"},
            {"pollInterval",  "INT NOT NULL DEFAULT 1000"}
        };

        for (const ColDef &col : requiredCols) {
            if (!record.contains(col.name)) {
                QString alter = QString("ALTER TABLE listOidCommand ADD COLUMN %1 %2")
                .arg(col.name, col.type);

                if (!query.exec(alter)) {
                    qCritical() << "Failed to add column" << col.name << ":" << query.lastError().text();
                } else {
                    qDebug() << "Added column:" << col.name;
                }
            }
        }

        // ลบ column เก่าที่ไม่ใช้แล้ว (MySQL ทำ DROP COLUMN ได้ตรง ๆ)
        if (record.contains("freq")) {
            if (!query.exec("ALTER TABLE listOidCommand DROP COLUMN freq")) {
                qCritical() << "Failed to drop column freq:" << query.lastError().text();
            } else {
                qDebug() << "Dropped old column: freq";
            }
        }

        if (record.contains("rssi")) {
            if (!query.exec("ALTER TABLE listOidCommand DROP COLUMN rssi")) {
                qCritical() << "Failed to drop column rssi:" << query.lastError().text();
            } else {
                qDebug() << "Dropped old column: rssi";
            }
        }

    } else {
        QString createTable = R"(
            CREATE TABLE listOidCommand (
                id             INT AUTO_INCREMENT PRIMARY KEY,
                name           VARCHAR(100) NOT NULL,
                hasRxRadio     BOOLEAN NOT NULL DEFAULT 0,
                ip             VARCHAR(50),
                oidFrequency   VARCHAR(100),
                oidRssi        VARCHAR(100),
                oidStatus      VARCHAR(100),
                oidSqlLevel    VARCHAR(100),
                snmpCommunity  VARCHAR(100) DEFAULT 'public',
                snmpPort       VARCHAR(10) DEFAULT '161',
                pollInterval   INT NOT NULL DEFAULT 1000
            )
        )";

        if (!query.exec(createTable)) {
            qCritical() << "Failed to create table:" << query.lastError().text();
        } else {
            qDebug() << "Table listOidCommand created successfully.";
        }
    }

    db.close();
}

bool Database::exportOidCommandToJson(const QString &filePath)
{
    qDebug() << "==== exportOidCommandToJson ====";
    qDebug() << "input filePath =" << filePath;
    qDebug() << "absolute filePath =" << QFileInfo(filePath).absoluteFilePath();
    qDebug() << "absolute dir =" << QFileInfo(filePath).absolutePath();
    qDebug() << "current path =" << QDir::currentPath();

    if (!db.isOpen()) {
        if (!db.open()) {
            qCritical() << "Cannot open database for JSON export:" << db.lastError().text();
            return false;
        }
    }

    QSqlQuery query(db);
    query.prepare(R"(
        SELECT
            id,
            name,
            hasRxRadio,
            ip,
            oidFrequency,
            oidRssi,
            oidStatus,
            oidSqlLevel,
            snmpCommunity,
            snmpPort,
            pollInterval
        FROM listOidCommand
        ORDER BY id ASC
    )");

    if (!query.exec()) {
        qCritical() << "Failed to read listOidCommand for JSON export:" << query.lastError().text();
        return false;
    }

    QJsonArray jsonArray;

    while (query.next()) {
        const QString name          = query.value("name").toString();
        const bool hasRxRadio       = query.value("hasRxRadio").toBool();
        const QString ip            = query.value("ip").toString();
        const QString oidFrequency  = query.value("oidFrequency").toString();
        const QString oidRssi       = query.value("oidRssi").toString();
        const QString oidStatus     = query.value("oidStatus").toString();
        const QString oidSqlLevel   = query.value("oidSqlLevel").toString();
        const QString snmpCommunity = query.value("snmpCommunity").toString();
        const QString snmpPort      = query.value("snmpPort").toString();
        const int pollInterval      = query.value("pollInterval").toInt();

        QJsonObject obj;
        obj["profileName"]  = name;
        obj["radioModel"]   = name;
        obj["hasRxRadio"]   = hasRxRadio;
        obj["ip"]           = ip;
        obj["community"]    = snmpCommunity;
        obj["port"]         = snmpPort.toInt();
        obj["intervalMs"]   = pollInterval;
        obj["oidFrequency"] = oidFrequency;
        obj["oidRssi"]      = oidRssi;
        obj["oidStatus"]    = oidStatus;
        obj["oidSqlLevel"]  = oidSqlLevel;

        jsonArray.append(obj);
    }

    QFileInfo fileInfo(filePath);
    const QString dirPath = fileInfo.absolutePath();

    if (!dirPath.isEmpty()) {
        QDir dir;
        if (!dir.exists(dirPath)) {
            qDebug() << "Directory does not exist, creating:" << dirPath;
            if (!dir.mkpath(dirPath)) {
                qCritical() << "Failed to create directory for JSON file:" << dirPath;
                return false;
            }
        }
    }

    QFile file(filePath);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Truncate | QIODevice::Text)) {
        qCritical() << "Failed to open JSON file for writing:" << file.errorString();
        qCritical() << "Target file path:" << file.fileName();
        return false;
    }

    QJsonDocument doc(jsonArray);
    QByteArray jsonData = doc.toJson(QJsonDocument::Indented);

    qint64 written = file.write(jsonData);
    file.flush();
    file.close();

    if (written != jsonData.size()) {
        qCritical() << "Write incomplete. written =" << written
                    << "expected =" << jsonData.size();
        return false;
    }

    if (!QFile::exists(filePath)) {
        qCritical() << "File still does not exist after write:" << filePath;
        return false;
    }

    qDebug() << "Exported OID profiles to JSON:" << filePath;
    qDebug() << "JSON bytes written =" << written;
    return true;
}

void Database::insertOidCommand(int id, QString name, bool hasRxRadio, QString ip,
                                QString oidFrequency, QString oidRssi,
                                QString oidStatus, QString oidSqlLevel,
                                QString snmpCommunity, QString snmpPort, int pollInterval)
{
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    // sanitize / fallback
    name = name.trimmed();
    ip = ip.trimmed();
    oidFrequency = oidFrequency.trimmed();
    oidRssi = oidRssi.trimmed();
    oidStatus = oidStatus.trimmed();
    oidSqlLevel = oidSqlLevel.trimmed();
    snmpCommunity = snmpCommunity.trimmed();
    snmpPort = snmpPort.trimmed();

    if (snmpCommunity.isEmpty())
        snmpCommunity = "public";

    if (snmpPort.isEmpty())
        snmpPort = "161";

    if (pollInterval <= 0)
        pollInterval = 2000;

    // name ต้องไม่ว่าง
    if (name.isEmpty()) {
        qWarning() << "[Insert Aborted] name/profileName is empty";
        db.close();
        return;
    }

    QSqlQuery insertQuery(db);
    insertQuery.prepare(R"(
        INSERT INTO listOidCommand
            (id, name, hasRxRadio, ip, oidFrequency, oidRssi, oidStatus, oidSqlLevel,
             snmpCommunity, snmpPort, pollInterval)
        VALUES
            (:id, :name, :hasRxRadio, :ip, :oidFrequency, :oidRssi, :oidStatus, :oidSqlLevel,
             :snmpCommunity, :snmpPort, :pollInterval)
    )");

    insertQuery.bindValue(":id",            id);
    insertQuery.bindValue(":name",          name);
    insertQuery.bindValue(":hasRxRadio",    hasRxRadio ? 1 : 0);
    insertQuery.bindValue(":ip",            ip);
    insertQuery.bindValue(":oidFrequency",  oidFrequency);
    insertQuery.bindValue(":oidRssi",       oidRssi);
    insertQuery.bindValue(":oidStatus",     oidStatus);
    insertQuery.bindValue(":oidSqlLevel",   oidSqlLevel);
    insertQuery.bindValue(":snmpCommunity", snmpCommunity);
    insertQuery.bindValue(":snmpPort",      snmpPort);
    insertQuery.bindValue(":pollInterval",  pollInterval);

    OidCommand oid;
    if (!insertQuery.exec()) {
        qWarning() << "[Insert Failed]" << insertQuery.lastError().text();
        qWarning() << "[Insert Values]"
                   << "id=" << id
                   << "name=" << name
                   << "hasRxRadio=" << hasRxRadio
                   << "ip=" << ip
                   << "oidFrequency=" << oidFrequency
                   << "oidRssi=" << oidRssi
                   << "oidStatus=" << oidStatus
                   << "oidSqlLevel=" << oidSqlLevel
                   << "snmpCommunity=" << snmpCommunity
                   << "snmpPort=" << snmpPort
                   << "pollInterval=" << pollInterval;
    } else {
        oid.id            = id;
        oid.name          = name;
        oid.hasRxRadio    = hasRxRadio;
        oid.ip            = ip;
        oid.oidFrequency  = oidFrequency;
        oid.oidRssi       = oidRssi;
        oid.oidStatus     = oidStatus;
        oid.oidSqlLevel   = oidSqlLevel;
        oid.snmpCommunity = snmpCommunity;
        oid.snmpPort      = snmpPort;
        oid.pollInterval  = pollInterval;
        oid.visible       = true;

        oidList.append(oid);
        emit updateDataSlot(oid, id);

        qDebug() << "[Inserted]" << name;

        QString jsonPath = QDir::homePath() + "/.config/listOid/oid_profiles.json";
        if (!exportOidCommandToJson(jsonPath)) {
            qWarning() << "Insert succeeded, but JSON export failed.";
        }
    }

    db.close();
}

void Database::updateOidCommand(int id, QString name, bool hasRxRadio, QString ip,
                                QString oidFrequency, QString oidRssi,
                                QString oidStatus, QString oidSqlLevel,
                                QString snmpCommunity, QString snmpPort, int pollInterval)
{
    qDebug() << "========== updateOidCommand ==========";
    qDebug() << "input id           =" << id;
    qDebug() << "input name         =" << name;
    qDebug() << "input hasRxRadio   =" << hasRxRadio;
    qDebug() << "input ip           =" << ip;
    qDebug() << "input oidFrequency =" << oidFrequency;
    qDebug() << "input oidRssi      =" << oidRssi;
    qDebug() << "input oidStatus    =" << oidStatus;
    qDebug() << "input oidSqlLevel  =" << oidSqlLevel;
    qDebug() << "input snmpCommunity=" << snmpCommunity;
    qDebug() << "input snmpPort     =" << snmpPort;
    qDebug() << "input pollInterval =" << pollInterval;

    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    // sanitize / fallback
    name = name.trimmed();
    ip = ip.trimmed();
    oidFrequency = oidFrequency.trimmed();
    oidRssi = oidRssi.trimmed();
    oidStatus = oidStatus.trimmed();
    oidSqlLevel = oidSqlLevel.trimmed();
    snmpCommunity = snmpCommunity.trimmed();
    snmpPort = snmpPort.trimmed();

    if (snmpCommunity.isEmpty())
        snmpCommunity = "public";

    if (snmpPort.isEmpty())
        snmpPort = "161";

    if (pollInterval <= 0)
        pollInterval = 2000;

    qDebug() << "sanitized name         =" << name;
    qDebug() << "sanitized ip           =" << ip;
    qDebug() << "sanitized oidFrequency =" << oidFrequency;
    qDebug() << "sanitized oidRssi      =" << oidRssi;
    qDebug() << "sanitized oidStatus    =" << oidStatus;
    qDebug() << "sanitized oidSqlLevel  =" << oidSqlLevel;
    qDebug() << "sanitized snmpCommunity=" << snmpCommunity;
    qDebug() << "sanitized snmpPort     =" << snmpPort;
    qDebug() << "sanitized pollInterval =" << pollInterval;

    if (name.isEmpty()) {
        qWarning() << "[Update Aborted] name is empty";
        db.close();
        return;
    }

    QSqlQuery updateQuery(db);
    updateQuery.prepare(R"(
        UPDATE listOidCommand
        SET name          = :name,
            hasRxRadio    = :hasRxRadio,
            ip            = :ip,
            oidFrequency  = :oidFrequency,
            oidRssi       = :oidRssi,
            oidStatus     = :oidStatus,
            oidSqlLevel   = :oidSqlLevel,
            snmpCommunity = :snmpCommunity,
            snmpPort      = :snmpPort,
            pollInterval  = :pollInterval
        WHERE id = :id
    )");

    updateQuery.bindValue(":id",            id);
    updateQuery.bindValue(":name",          name);
    updateQuery.bindValue(":hasRxRadio",    hasRxRadio ? 1 : 0);
    updateQuery.bindValue(":ip",            ip);
    updateQuery.bindValue(":oidFrequency",  oidFrequency);
    updateQuery.bindValue(":oidRssi",       oidRssi);
    updateQuery.bindValue(":oidStatus",     oidStatus);
    updateQuery.bindValue(":oidSqlLevel",   oidSqlLevel);
    updateQuery.bindValue(":snmpCommunity", snmpCommunity);
    updateQuery.bindValue(":snmpPort",      snmpPort);
    updateQuery.bindValue(":pollInterval",  pollInterval);

    qDebug() << "Executing UPDATE for id =" << id;

    if (!updateQuery.exec()) {
        qWarning() << "[Update Failed]" << updateQuery.lastError().text();
        qWarning() << "[Update Values]"
                   << "id=" << id
                   << "name=" << name
                   << "hasRxRadio=" << hasRxRadio
                   << "ip=" << ip
                   << "oidFrequency=" << oidFrequency
                   << "oidRssi=" << oidRssi
                   << "oidStatus=" << oidStatus
                   << "oidSqlLevel=" << oidSqlLevel
                   << "snmpCommunity=" << snmpCommunity
                   << "snmpPort=" << snmpPort
                   << "pollInterval=" << pollInterval;

        db.close();
        return;
    }

    qDebug() << "[Update OK] rowsAffected =" << updateQuery.numRowsAffected();

    if (updateQuery.numRowsAffected() == 0) {
        qWarning() << "[Update Warning] No row updated for id =" << id;
    } else {
        qDebug() << "[Updated]" << name;
    }

    bool foundInList = false;
    for (OidCommand &item : oidList) {
        qDebug() << "Checking oidList item.id =" << item.id;
        if (item.id == id) {
            qDebug() << "Matched oidList item.id =" << item.id;

            item.name          = name;
            item.hasRxRadio    = hasRxRadio;
            item.ip            = ip;
            item.oidFrequency  = oidFrequency;
            item.oidRssi       = oidRssi;
            item.oidStatus     = oidStatus;
            item.oidSqlLevel   = oidSqlLevel;
            item.snmpCommunity = snmpCommunity;
            item.snmpPort      = snmpPort;
            item.pollInterval  = pollInterval;
            item.visible       = true;

            qDebug() << "Updated oidList item:";
            qDebug() << " item.id           =" << item.id;
            qDebug() << " item.name         =" << item.name;
            qDebug() << " item.hasRxRadio   =" << item.hasRxRadio;
            qDebug() << " item.ip           =" << item.ip;
            qDebug() << " item.oidFrequency =" << item.oidFrequency;
            qDebug() << " item.oidRssi      =" << item.oidRssi;
            qDebug() << " item.oidStatus    =" << item.oidStatus;
            qDebug() << " item.oidSqlLevel  =" << item.oidSqlLevel;
            qDebug() << " item.snmpCommunity=" << item.snmpCommunity;
            qDebug() << " item.snmpPort     =" << item.snmpPort;
            qDebug() << " item.pollInterval =" << item.pollInterval;
            qDebug() << " item.visible      =" << item.visible;

            emit updateDataSlot(item, id);
            qDebug() << "emit updateDataSlot(item," << id << ")";
            foundInList = true;
            break;
        }
    }

    if (!foundInList) {
        qWarning() << "[Update Warning] id not found in oidList:" << id;
    }

    QString jsonPath = QDir::homePath() + "/.config/listOid/oid_profiles.json";
    qDebug() << "Export JSON path =" << jsonPath;

    if (!exportOidCommandToJson(jsonPath)) {
        qWarning() << "Update succeeded, but JSON export failed.";
    } else {
        qDebug() << "JSON export success";
    }

    db.close();
    qDebug() << "========== updateOidCommand done ==========";
}

void Database::selectOidCommands()
{
    if (!db.open()) {
        qCritical() << "Cannot open database:" << db.lastError().text();
        return;
    }

    oidList.clear();   // กันข้อมูลสะสมซ้ำ

    QSqlQuery query(db);
    if (!query.exec("SELECT id, name, hasRxRadio, ip, oidFrequency, oidRssi, oidStatus, oidSqlLevel, snmpCommunity, snmpPort, pollInterval FROM listOidCommand")) {
        qWarning() << "[selectOidCommands] Query failed:" << query.lastError().text();
        db.close();
        return;
    }

    while (query.next()) {
        OidCommand oid;
        oid.id            = query.value(0).toInt();   // real DB id only
        oid.name          = query.value(1).toString();
        oid.hasRxRadio    = query.value(2).toBool();
        oid.ip            = query.value(3).toString();
        oid.oidFrequency  = query.value(4).toString();
        oid.oidRssi       = query.value(5).toString();
        oid.oidStatus     = query.value(6).toString();
        oid.oidSqlLevel   = query.value(7).toString();
        oid.snmpCommunity = query.value(8).toString();
        oid.snmpPort      = query.value(9).toString();
        oid.pollInterval  = query.value(10).toInt();
        oid.visible       = true;
        oidList.append(oid);

        qDebug() << "selectOidCommands ID << " << oid.id << " >>.";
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

    // export JSON หลัง insert สำเร็จ
    QString jsonPath = QDir::homePath() + "/.config/listOid/oid_profiles.json";
    if (!exportOidCommandToJson(jsonPath)) {
        qWarning() << "Insert succeeded, but JSON export failed.";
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
