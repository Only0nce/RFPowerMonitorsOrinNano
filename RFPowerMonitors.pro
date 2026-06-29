QT += charts qml quick location multimedia
QT += network websockets core
QT += sql
CONFIG += c++11 console
LIBS += -lgpiod -lnetsnmp -lnetsnmpagent -lnetsnmphelpers -pthread


# ============================================================
# Hardware feature selection
# ============================================================
# Default build is Ethernet-only.
# Enable WiFi/Hotspot feature:
#   qmake RFPowerMonitors.pro CONFIG+=HW_WIFI
# Enable 5G feature:
#   qmake RFPowerMonitors.pro CONFIG+=HW_5G
# Enable both:
#   qmake RFPowerMonitors.pro CONFIG+=HW_WIFI CONFIG+=HW_5G
#
# Notes:
# - These macros are passed to C++ as IVIEW_HAS_WIFI / IVIEW_HAS_5G.
# - QML receives the same values through the iviewFeatures context property.
# - WiFi QML files stay in qml.qrc for safety, but the menu/navigation is hidden
#   and C++ blocks WiFi commands when HW_WIFI is not enabled.
# ============================================================

CONFIG+=HW_5G
CONFIG+=HW_WIFI

contains(CONFIG, HW_WIFI) {
    DEFINES += IVIEW_HAS_WIFI
    message("Build feature: WiFi/Hotspot enabled")
} else {
    message("Build feature: WiFi/Hotspot disabled")
}

contains(CONFIG, HW_5G) {
    DEFINES += IVIEW_HAS_5G
    message("Build feature: 5G enabled")
} else {
    message("Build feature: 5G disabled")
}

# The following define makes your compiler emit warnings if you use
# any Qt feature that has been marked deprecated (the exact warnings
# depend on your compiler). Refer to the documentation for the
# deprecated API to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0
DEFINES += QT_NO_DEBUG_OUTPUT
SOURCES += \
        ChatServer.cpp \
        Database.cpp \
        Function.cpp \
        MainWindow.cpp \
        SnmpWalker.cpp \
        SocketClient.cpp \
        main.cpp \
        mouseeventspy.cpp \
        networkmng.cpp \
        newGPIOClass.cpp \
        screencapture.cpp

RESOURCES += qml.qrc

# Additional import path used to resolve QML modules in Qt Creator's code model
QML_IMPORT_PATH =

# Additional import path used to resolve QML modules just for Qt Quick Designer
QML_DESIGNER_IMPORT_PATH =

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

HEADERS += \
    ChatServer.h \
    Database.h \
    MainWindow.h \
    SnmpWalker.h \
    SocketClient.h \
    mouseeventspy.h \
    networkmng.h \
    newGPIOClass.h \
    screencapture.h

linux-jetson-nano2g-g++:{
    INCLUDEPATH += /home/ubuntu/BackupData/BackupData/nano2GB/sysroot/usr/local/include
    INCLUDEPATH += /home/ubuntu/BackupData/BackupData/nano2GB/sysroot/usr/include/aarch64-linux-gnu
    INCLUDEPATH += /usr/include
}
