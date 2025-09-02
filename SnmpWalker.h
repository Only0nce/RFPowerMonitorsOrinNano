#ifndef SNMPWALKER_H
#define SNMPWALKER_H

#include <QObject>
#include <QString>
#include <QList>
#include <QPair>
#include <QDebug>

extern "C" {
#include <net-snmp/net-snmp-config.h>
#include <net-snmp/net-snmp-includes.h>
}

class SnmpWalker : public QObject
{
    Q_OBJECT

public:
    explicit SnmpWalker(QObject *parent = nullptr);
    ~SnmpWalker();

    void walk(const QString &ipAddress, const QString &community, const QString &oidRoot);


signals:
    void entryFound(const QString &oid, const QString &value);
    void walkFinished();
    void walkError(const QString &error);

public slots:
    void get(const QString &ipAddress, const QString &community, const QString &oidStr, int timeoutMs);

private:
    void initialize();
    void cleanup();
};

#endif // SNMPWALKER_H
