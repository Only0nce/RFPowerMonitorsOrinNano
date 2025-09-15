import QtQuick 2.7
import QtQml 2.7
import Qt.labs.settings 1.0
import QtQuick.Controls 2.1
import QtQuick.Controls.Material 2.1
import QtQuick.Layouts 1.0

Item {
    id: root
    property real aValue: 50
    property real aMaxValue: 100
    property real size: 200
    property string name: "My Progress"
    width: size
    height: size/5

    Label {
        id: label
        text: name
        font.family: uiFamily
        anchors.leftMargin: 0
        anchors.rightMargin: 0
        anchors.fill: parent
        verticalAlignment: Text.AlignTop
        horizontalAlignment: Text.AlignLeft
        font.pointSize: 12
    }

    Label {
        id: value
        text: aValue
        font.family: uiFamily
        anchors.rightMargin: 10
        anchors.fill: parent
        verticalAlignment: Text.AlignTop
        horizontalAlignment: Text.AlignRight
        font.pointSize: 12
    }
    MyProgress {
        id: myProgress
        height: 7
        anchors.top: parent.top
        anchors.topMargin: 20
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.left: parent.left
        anchors.leftMargin: 0
        colorStye: true
        Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
        strengthRed: 90
        strengthYellow: 50
        arcEnd: (aValue/aMaxValue)*100
        numcolorStye: 3
    }

}
