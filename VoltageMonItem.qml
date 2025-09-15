import QtQuick 2.7
import QtQuick.Controls 2.1
import QtQuick.Layouts 1.3
import QtGraphicalEffects 1.0
import QtQuick.Controls.Material 2.1
import QtGraphicalEffects 1.0
import QtCharts 2.2
Item {
    property string name: _stationName + " " + (_frequency/1e6).toFixed(4) + " MHz"
    property real listSize: 4

    property real _txIndex: 0
    property real _fwdPowerVoltage: 10
    property real _rwdPowerVoltage: 10
    property real _maxVoltage: 4.096
    property bool _connectionStatus: true
    property string _stationName: "Station Name"
    property real _frequency: 0
    property real _databaseId: 0
    property alias button: button

    Component.onCompleted:
    {
        title.text = _frequency == 0 ? _stationName : name
    }

    on_StationNameChanged: {
        name = _stationName + " " + (_frequency/1e6).toFixed(4) + " MHz"
        title.text = _frequency == 0 ? _stationName : name
    }
    on_FrequencyChanged: {
        name = _stationName + " " + (_frequency/1e6).toFixed(4) + " MHz"
        title.text = _frequency == 0 ? _stationName : name
    }


    DropShadow {
        id: dropShadow
        anchors.fill: rectangle
        horizontalOffset: 0//rectangle.height/100
        verticalOffset: 0//rectangle.height/100
        radius: rectangle.radius
        samples: 9
        color: "#060606"//rectangle.color
        opacity: 1
        source: rectangle
    }



    Rectangle {
        id: rectangle
        width: 600
        height: 400
        anchors.fill: parent
        color: "#6626282b"
        radius: parent.height/50
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 0

        ColumnLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom



            Text {
                id: title
                font.family: uiFamily
                color: "#e6ffffff"
                text: _stationName
                horizontalAlignment: Text.AlignHCenter
                Layout.fillWidth: true
                verticalAlignment: Text.AlignVCenter
                Layout.rowSpan: 1
                Layout.columnSpan: 1
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                font.bold: true
                font.pixelSize: rectangle.height/10
            }


            ColumnLayout {
                id: fwd
                spacing: 0
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width*0.7
                Layout.preferredHeight: rectangle.height/2.2
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter

                Text {
                    font.family: uiFamily
                    id: fwdPowerV
                    color: "#e6ffffff"
                    text: _fwdPowerVoltage.toFixed(3)+" Volt"
                    Layout.preferredHeight: rectangle.height/4
                    verticalAlignment: Text.AlignVCenter
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: rectangle.height/6
                }


                MyProgress {
                    id: progress_fwd_powerV
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    Layout.preferredHeight: rectangle.height/40
                    Layout.preferredWidth: parent.width*0.95
                    colorStye: true
                    strengthRed: 90
                    strengthYellow: 50
                    arcEnd: (_fwdPowerVoltage/_maxVoltage)*100
                    numcolorStye: 3
                }
                Text {
                    font.family: uiFamily
                    id: element1
                    color: "#99ffffff"
                    text: qsTr("Forward Power Voltage")
                    Layout.preferredHeight: rectangle.height/12
                    verticalAlignment: Text.AlignVCenter
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    font.pixelSize: rectangle.height/15
                }

            }

            ColumnLayout {
                id: rwd
                spacing: 0
                Layout.fillHeight: true
                Layout.preferredWidth: parent.width*0.7
                Layout.preferredHeight: rectangle.height/2.2
                Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter

                Text {
                    font.family: uiFamily
                    id: rwdPowerV
                    color: "#e6ffffff"
                    text: _rwdPowerVoltage.toFixed(3)+" Volt"
                    Layout.preferredHeight: rectangle.height/4
                    verticalAlignment: Text.AlignVCenter
                    Layout.fillHeight: false
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: rectangle.height/6
                }


                MyProgress {
                    id: progress_rwd_powerV
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    Layout.preferredHeight: rectangle.height/40
                    Layout.preferredWidth: parent.width*0.95
                    colorStye: true
                    strengthRed: 90
                    strengthYellow: 50
                    arcEnd: (_rwdPowerVoltage/_maxVoltage)*100
                    numcolorStye: 3
                }
                Text {
                    font.family: uiFamily
                    id: element2
                    color: "#99ffffff"
                    text: qsTr("Reward Power Voltage")
                    Layout.preferredHeight: rectangle.height/12
                    verticalAlignment: Text.AlignVCenter
                    Layout.fillHeight: false
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
                    font.pixelSize: rectangle.height/15
                }

            }




        }

    }


    Rectangle {
        id: rectangle1
        visible: _connectionStatus == false
        anchors.fill: parent
        color: "#cc26282b"
        radius: parent.height/50
        border.color: "#ccc70000"
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        border.width: 3

        ColumnLayout {
            anchors.fill: parent

            Image {
                id: image
                opacity: 0.8
                Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
                Layout.preferredHeight: 100
                Layout.preferredWidth: 100
                source: "images/warning-icon.png"
                fillMode: Image.PreserveAspectFit
            }

            Label {
                font.family: uiFamily
                id: label
                color: "#80ffffff"
                text: qsTr("Not Connected")
                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                font.pointSize: 18
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
    ToolButton {
        id: button
        z: 2
        anchors.fill: parent
        onClicked: {

        }
    }
}

















































































/*##^##
Designer {
    D{i:0;autoSize:true;height:400;width:600}
}
##^##*/
