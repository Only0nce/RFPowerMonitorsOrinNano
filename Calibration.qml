import QtQuick 2.0

Item {
    property real row: 4
    property real column: 4
    GridView {
        id: gridView
        anchors.rightMargin: 0
        anchors.leftMargin: 0
        anchors.bottomMargin: 0
        anchors.topMargin: 10
        anchors.fill: parent
        clip: true
        flow: GridView.FlowLeftToRight
        contentHeight: (height/row)
        contentWidth: (width/column)
        cellHeight: height/row
        cellWidth: width/column
        delegate: Item {
            id: itemMonitor
            height: gridView.cellHeight
            width: gridView.cellWidth
            TransmitterButton {
                height: (gridView.height/row)*0.95
                width: (gridView.width/column)*0.95
                anchors.centerIn: parent
                iconName: stationName
                buttonID: txIndex
                backButtonImage.source: "images/radioIcon.png"
                button.onClicked:
                {
                    if (listView.currentIndex != 8)
                    {
                        currentTxIDDashboard = buttonID
                        currentDashboard = buttonID
                        listView.currentIndex = 8
                    }
                }
            }
        }
        model: listTx
    }
}
