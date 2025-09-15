import QtQuick 2.12
import Qt.labs.settings 1.0
import QtQuick.Controls.Material 2.1
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.0
import QtGraphicalEffects 1.12
Item {
    width: 515
    height: 275/4
    property string name: "IP Address"
    property string addressValue: "0.0.0.0"
    property variant stringList: addressValue.split('.')
    property int address0: 255
    property int address1: 255
    property int address2: 255
    property int address3: 255
    property bool addressEditLocalAddressConf: true
    property string setAddress: spinboxAddress0.value.toFixed(0).toString()+"."+spinboxAddress1.value.toFixed(0).toString()+"." +spinboxAddress2.value.toFixed(0).toString()+"."+spinboxAddress3.value.toFixed(0).toString()
    property bool dhcpOn: false
    onAddressValueChanged: {
        address0 = stringList[0]
        address1 = stringList[1]
        address2 = stringList[2]
        address3 = stringList[3]
    }

    Rectangle {
        id: addressRec
        color: "#00000000"
        border.color: "#4cffffff"
        anchors.fill: parent
        Label {
            id: lableAddress
            color: "#a5ffffff"
            text: name
            font.family: uiFamily
            anchors.fill: parent
            lineHeight: 0.9
            anchors.leftMargin: 5
            z: -1
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 5
            SpinBox {
                id: spinboxAddress0
                enabled: dhcpOn == false
                bottomPadding: 6
                Layout.preferredHeight: 60
                down.indicator.visible: false
                up.indicator.width: 0
                font.pointSize: 20
                font.family: uiFamily
                up.indicator.visible: false
                value: address0
                editable: true
                down.indicator.width: 0
                Layout.fillWidth: true
                to: 255
                from: 0
            }

            SpinBox {
                id: spinboxAddress1
                enabled: dhcpOn == false
                bottomPadding: 6
                down.indicator.visible: false
                up.indicator.width: 0
                font.pointSize: 20
                font.family: uiFamily
                up.indicator.visible: false
                value: address1
                Layout.preferredHeight: 60
                editable: true
                down.indicator.width: 0
                Layout.fillWidth: true
                to: 255
                from: 0
            }

            SpinBox {
                id: spinboxAddress2
                enabled: dhcpOn == false
                bottomPadding: 6
                down.indicator.visible: false
                up.indicator.width: 0
                font.pointSize: 20
                font.family: uiFamily
                up.indicator.visible: false
                value: address2
                Layout.preferredHeight: 60
                editable: true
                down.indicator.width: 0
                Layout.fillWidth: true
                to: 255
                from: 0
            }

            SpinBox {
                id: spinboxAddress3
                enabled: dhcpOn == false
                bottomPadding: 6
                down.indicator.visible: false
                up.indicator.width: 0
                font.pointSize: 20
                font.family: uiFamily
                up.indicator.visible: false
                value: address3
                Layout.preferredHeight: 60
                editable: true
                down.indicator.width: 0
                Layout.fillWidth: true
                to: 255
                from: 0
            }
            anchors.rightMargin: 5
        }
        Layout.preferredHeight: 80
        enabled: addressEditLocalAddressConf
        Layout.fillHeight: true
        Layout.fillWidth: true
    }

}

/*##^##
Designer {
    D{i:0;formeditorColor:"#000000"}D{i:2}D{i:4}D{i:5}D{i:6}D{i:7}D{i:3}D{i:1}
}
##^##*/
