import QtQuick 2.0

Item {
    property real row: 4
    property real column: 4
    GridView {
        id: gridView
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
                iconName: name
                buttonID: index
                backButtonImage.source: source
                button.onClicked:
                {
                    if (listView.currentIndex != 3)
                    {
                        currentTxIDsettingup = buttonID
//                        stackView.pop(null)
                        listView.currentIndex = 3
                    }
                }
            }
        }
        model: listTransmitter
    }
}
