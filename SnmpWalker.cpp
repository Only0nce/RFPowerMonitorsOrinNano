#include "SnmpWalker.h"

SnmpWalker::SnmpWalker(QObject *parent) : QObject(parent) {
    initialize();
}

SnmpWalker::~SnmpWalker() {
    cleanup();
}

void SnmpWalker::initialize() {
    init_snmp("qt_snmp_walker");
    snmp_enable_stderrlog(); // log to stderr
}

void SnmpWalker::cleanup() {
    snmp_shutdown("qt_snmp_walker");
}

void SnmpWalker::walk(const QString &ipAddress, const QString &community, const QString &oidRoot) {
    struct snmp_session session, *ss;
    struct snmp_pdu *pdu, *response;
    struct variable_list *vars;

    oid name[MAX_OID_LEN];
    size_t name_length = MAX_OID_LEN;

    init_snmp("qt_snmp_walker");
    snmp_sess_init(&session);
    session.peername = strdup(ipAddress.toUtf8().constData());
    session.version = SNMP_VERSION_2c;
    session.community = (u_char*)strdup(community.toUtf8().constData());
    session.community_len = community.length();

    SOCK_STARTUP;
    ss = snmp_open(&session);
    if (!ss) {
        emit walkError("Failed to open SNMP session");
        SOCK_CLEANUP;
        return;
    }

    if (!read_objid(oidRoot.toUtf8().constData(), name, &name_length)) {
        emit walkError("Invalid OID format");
        snmp_close(ss);
        SOCK_CLEANUP;
        return;
    }

    bool running = true;
    while (running) {
        pdu = snmp_pdu_create(SNMP_MSG_GETNEXT);
        snmp_add_null_var(pdu, name, name_length);

        int status = snmp_synch_response(ss, pdu, &response);
        if (status == STAT_SUCCESS && response->errstat == SNMP_ERR_NOERROR) {
            vars = response->variables;

            if (snmp_oid_compare(name, name_length, vars->name, vars->name_length) >= 0 ||
                snmp_oidtree_compare(name, name_length, vars->name, vars->name_length) != 0) {
                running = false;
            } else {
                char oid_buf[1024] = {0};
                char val_buf[1024] = {0};

                snprint_objid(oid_buf, sizeof(oid_buf), vars->name, vars->name_length);
                snprint_value(val_buf, sizeof(val_buf), vars->name, vars->name_length, vars);

                emit entryFound(QString::fromUtf8(oid_buf), QString::fromUtf8(val_buf));

                memcpy(name, vars->name, vars->name_length * sizeof(oid));
                name_length = vars->name_length;
            }
        } else {
            if (status == STAT_SUCCESS)
                emit walkError(QString("Error: %1").arg(snmp_errstring(response->errstat)));
            else
                emit walkError("SNMP request failed");
            running = false;
        }

        if (response) snmp_free_pdu(response);
    }

    snmp_close(ss);
    SOCK_CLEANUP;
    emit walkFinished();
}

// เปลี่ยนพารามิเตอร์จาก timeoutSec เป็น timeoutMs (มิลลิวินาที)
void SnmpWalker::get(const QString &ipAddress,
                     const QString &community,
                     const QString &oidStr,
                     int timeoutMs)   // milliseconds until first timeout, no retries
{
    struct snmp_session session, *ss;
    struct snmp_pdu *pdu, *response;
    oid anOID[MAX_OID_LEN];
    size_t anOID_len = MAX_OID_LEN;

    snmp_sess_init(&session);

    // ตั้ง timeout แล้วกำหนด retries = 0 (no retry)
    session.timeout = (long)timeoutMs * 1000L;  // ms → µs
    session.retries = 0;

    session.peername      = strdup(ipAddress.toUtf8().constData());
    session.version       = SNMP_VERSION_2c;
    session.community     = (u_char*)strdup(community.toUtf8().constData());
    session.community_len = community.length();

    SOCK_STARTUP;
    ss = snmp_open(&session);
    if (!ss) {
        emit walkError("Failed to open SNMP session");
        SOCK_CLEANUP;
        return;
    }

    if (!read_objid(oidStr.toUtf8().constData(), anOID, &anOID_len)) {
        emit walkError("Invalid OID format");
        snmp_close(ss);
        SOCK_CLEANUP;
        return;
    }

    pdu = snmp_pdu_create(SNMP_MSG_GET);
    snmp_add_null_var(pdu, anOID, anOID_len);

    int status = snmp_synch_response(ss, pdu, &response);
    if (status == STAT_SUCCESS && response->errstat == SNMP_ERR_NOERROR) {
        auto *vars = response->variables;
        char oid_buf[1024], val_buf[1024];
        snprint_objid(oid_buf, sizeof(oid_buf), vars->name, vars->name_length);
        snprint_value(val_buf, sizeof(val_buf),
                      vars->name, vars->name_length, vars);
        emit entryFound(QString::fromUtf8(oid_buf),
                        QString::fromUtf8(val_buf));
    } else {
        emit walkError("SNMP GET failed");
    }

    if (response)  snmp_free_pdu(response);
    snmp_close(ss);
    SOCK_CLEANUP;
    emit walkFinished();
}
