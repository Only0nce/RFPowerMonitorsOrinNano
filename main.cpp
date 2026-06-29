 #include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QtWidgets/QApplication>
#include <QtQuick/QQuickView>
#include <QtCore/QDir>
#include <QtQml/QQmlContext>
#include <QtQml/QQmlEngine>
#include <QVariantMap>
#include "MainWindow.h"
#include "mouseeventspy.h"
#include "screencapture.h"
int main(int argc, char *argv[])
{
#ifdef __x86_64__
    // do x64 stuff
#elif __aarch64__
    qputenv("DISPLAY", QByteArray(":0"));
    qputenv("QT_QPA_PLATFORM", QByteArray("eglfs"));
    qputenv("QT_QPA_EGLFS_INTEGRATION", QByteArray("eglfs_x11"));
    qputenv("QT_QPA_EGLFS_DEPTH", QByteArray("32"));
    qputenv("QT_QPA_EGLFS_PHYSICAL_WIDTH", QByteArray("151"));
    qputenv("QT_QPA_EGLFS_PHYSICAL_HEIGHT", QByteArray("94"));


#endif
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QFont newFont("Fantasy");

    QApplication app(argc, argv);
    QLoggingCategory::setFilterRules(QStringLiteral(
        "*.debug=false\n"
        "*.info=false\n"
        "*.warning=false"
        ));
    QGuiApplication::setOverrideCursor(QCursor(Qt::BlankCursor));
    //set font of application
    QGuiApplication::setFont(newFont);

    QQmlApplicationEngine engine;

    QVariantMap iviewFeatures;
#ifdef IVIEW_HAS_WIFI
    iviewFeatures.insert("wifi", true);
    iviewFeatures.insert("hotspot", true);
#else
    iviewFeatures.insert("wifi", false);
    iviewFeatures.insert("hotspot", false);
#endif

#ifdef IVIEW_HAS_5G
    iviewFeatures.insert("cellular5g", true);
#else
    iviewFeatures.insert("cellular5g", false);
#endif
    engine.rootContext()->setContextProperty("iviewFeatures", iviewFeatures);

    ImageProvider *imageProvider = new ImageProvider();

    qmlRegisterSingletonType<MouseEventSpy>("MouseEventSpy", 1, 0, "MouseEventSpy", MouseEventSpy::singletonProvider);

    const QUrl url(QStringLiteral("qrc:/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
                         if (!obj && url == objUrl)
                             QCoreApplication::exit(-1);
                     }, Qt::QueuedConnection);
    engine.load(url);
    QObject *topLevel = engine.rootObjects().value(0);

    MainWindow mainWindows;
    QQuickWindow *qmlWindow = qobject_cast<QQuickWindow *>(topLevel);
    QObject::connect(qmlWindow, SIGNAL(qmlCommand(QString)),&mainWindows, SLOT(cppSubmitTextFiled(QString)));


    QObject::connect(&mainWindows,SIGNAL(cppCommand(QVariant)),qmlWindow, SLOT(qmlSubmitTextFiled(QVariant)));


    QQuickWindow *view = dynamic_cast<QQuickWindow *>(engine.rootObjects().at(0));

    QObject::connect(view, SIGNAL(getScreenshot()),
                     imageProvider, SLOT(makeScreenshot()));


    return app.exec();
}

