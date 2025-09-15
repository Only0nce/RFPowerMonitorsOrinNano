import QtQuick 2.8
import Qt.labs.settings 1.0
import QtQuick.Controls 2.2
import QtQuick.Controls.Material 2.1
import QtQuick.Layouts 1.0
import QtQuick.Window 2.2
import QtLocation 5.8
Item {

    property var myModel: [4, 8, 12, 16, 20, 24, 28, 32]
    property real row: 8
    property real column: 1

    property real row2: 6
    property real column2: 2

    property real frequencyEdit: 0

    id: addrolesPage
    Material.theme: Material.Dark
    Material.accent: "#E91E63"
    property real roleID: 0
    property string roleData: ""
    Component.onCompleted:
    {
        console.log("currentRoleIDsetingup",currentRoleIDsetingup)
        if (currentRoleIDsetingup == 0){
            roleName.text = ""
            roleName.placeholderText = "Role Name"
            roleID = currentRoleIDsetingup
            listRoleConfig.get(0).txIdSelected = 0
            listRoleConfig.get(0).rs232On = false
            listRoleConfig.get(1).txIdSelected = 0
            listRoleConfig.get(1).rs232On = false
            listRoleConfig.get(2).txIdSelected = 0
            listRoleConfig.get(3).txIdSelected = 0
            listRoleConfig.get(4).txIdSelected = 0
            listRoleConfig.get(5).txIdSelected = 0
            listRoleConfig.get(6).txIdSelected = 0
            listRoleConfig.get(7).txIdSelected = 0
            listRoleConfig.get(8).txIdSelected = 0
            listRoleConfig.get(9).txIdSelected = 0
            listRoleConfig.get(10).txIdSelected = 0
            listRoleConfig.get(11).txIdSelected = 0
            listRoleConfig.get(12).txIdSelected = 0
            listRoleConfig.get(13).txIdSelected = 0
            listRoleConfig.get(14).txIdSelected = 0
            listRoleConfig.get(15).txIdSelected = 0
        }
        else {
            element.text = "Edit role"
            var currentroleIndex = checkCurrentRoleList(currentRoleIDsetingup)
            roleName.text            = listRole.get(currentroleIndex).name
            roleID = currentRoleIDsetingup
            listRoleConfig.get(0).txIdSelected = listRole.get(currentroleIndex).txId1
            listRoleConfig.get(0).rs232On = listRole.get(currentroleIndex).rs232Id1
            listRoleConfig.get(1).txIdSelected = listRole.get(currentroleIndex).txId2
            listRoleConfig.get(1).rs232On = listRole.get(currentroleIndex).rs232Id2
            listRoleConfig.get(2).txIdSelected = listRole.get(currentroleIndex).txId3
            listRoleConfig.get(3).txIdSelected = listRole.get(currentroleIndex).txId4
            listRoleConfig.get(4).txIdSelected = listRole.get(currentroleIndex).txId5
            listRoleConfig.get(5).txIdSelected = listRole.get(currentroleIndex).txId6
            listRoleConfig.get(6).txIdSelected = listRole.get(currentroleIndex).txId7
            listRoleConfig.get(7).txIdSelected = listRole.get(currentroleIndex).txId8
            listRoleConfig.get(8).txIdSelected = listRole.get(currentroleIndex).txId9
            listRoleConfig.get(9).txIdSelected = listRole.get(currentroleIndex).txId10
            listRoleConfig.get(10).txIdSelected = listRole.get(currentroleIndex).txId11
            listRoleConfig.get(11).txIdSelected = listRole.get(currentroleIndex).txId12
            listRoleConfig.get(12).txIdSelected = listRole.get(currentroleIndex).txId13
            listRoleConfig.get(13).txIdSelected = listRole.get(currentroleIndex).txId14
            listRoleConfig.get(14).txIdSelected = listRole.get(currentroleIndex).txId15
            listRoleConfig.get(15).txIdSelected = listRole.get(currentroleIndex).txId16
            console.log("listRoleConfig.get(0).txIdSelected",listRoleConfig.get(0).txIdSelected)
            console.log("listRoleConfig.get(1).txIdSelected",listRoleConfig.get(1).txIdSelected)
            console.log("listRoleConfig.get(0).rs232On",listRoleConfig.get(0).rs232On)
            console.log("listRoleConfig.get(1).rs232On",listRoleConfig.get(1).rs232On)
        }
    }

    onRoleIDChanged: {
        if (roleID == 0)
        {
            roleName.text = ""
            element.text = "New role"
            listRoleConfig.get(0).txIdSelected = 0
            listRoleConfig.get(0).rs232On = false
            listRoleConfig.get(1).txIdSelected = 0            
            listRoleConfig.get(1).rs232On = false
            listRoleConfig.get(2).txIdSelected = 0
            listRoleConfig.get(3).txIdSelected = 0
            listRoleConfig.get(4).txIdSelected = 0
            listRoleConfig.get(5).txIdSelected = 0
            listRoleConfig.get(6).txIdSelected = 0
            listRoleConfig.get(7).txIdSelected = 0
            listRoleConfig.get(8).txIdSelected = 0
            listRoleConfig.get(9).txIdSelected = 0
            listRoleConfig.get(10).txIdSelected = 0
            listRoleConfig.get(11).txIdSelected = 0
            listRoleConfig.get(12).txIdSelected = 0
            listRoleConfig.get(13).txIdSelected = 0
            listRoleConfig.get(14).txIdSelected = 0
            listRoleConfig.get(15).txIdSelected = 0
        }
        else
        {
            element.text = "Edit role"
            var currentroleIndex = checkCurrentRoleList(currentRoleIDsetingup)
            roleName.text            = listRole.get(currentroleIndex).name
            listRoleConfig.get(0).txIdSelected = listRole.get(currentroleIndex).txId1
            listRoleConfig.get(0).rs232On = listRole.get(currentroleIndex).rs232Id1
            listRoleConfig.get(1).txIdSelected = listRole.get(currentroleIndex).txId2
            listRoleConfig.get(1).rs232On = listRole.get(currentroleIndex).rs232Id2
            listRoleConfig.get(2).txIdSelected = listRole.get(currentroleIndex).txId3
            listRoleConfig.get(3).txIdSelected = listRole.get(currentroleIndex).txId4
            listRoleConfig.get(4).txIdSelected = listRole.get(currentroleIndex).txId5
            listRoleConfig.get(5).txIdSelected = listRole.get(currentroleIndex).txId6
            listRoleConfig.get(6).txIdSelected = listRole.get(currentroleIndex).txId7
            listRoleConfig.get(7).txIdSelected = listRole.get(currentroleIndex).txId8
            listRoleConfig.get(8).txIdSelected = listRole.get(currentroleIndex).txId9
            listRoleConfig.get(9).txIdSelected = listRole.get(currentroleIndex).txId10
            listRoleConfig.get(10).txIdSelected = listRole.get(currentroleIndex).txId11
            listRoleConfig.get(11).txIdSelected = listRole.get(currentroleIndex).txId12
            listRoleConfig.get(12).txIdSelected = listRole.get(currentroleIndex).txId13
            listRoleConfig.get(13).txIdSelected = listRole.get(currentroleIndex).txId14
            listRoleConfig.get(14).txIdSelected = listRole.get(currentroleIndex).txId15
            listRoleConfig.get(15).txIdSelected = listRole.get(currentroleIndex).txId16
            console.log("listRole",listRole.get(currentroleIndex).txId13,listRole.get(currentroleIndex).txId14,listRole.get(currentroleIndex).txId15,listRole.get(currentroleIndex).txId16);
        }
    }

    Popup {
        id: removeRoleDialog
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        x: Math.round((parent.width - width) / 2)
        y: Math.round((parent.height - height) / 2)
        width: 420
        height: 240
        implicitWidth: 0
        dim: true
        modal: true
        clip: false
//        dragMargin: 0
//        edge: Qt.TopEdge
        Material.background:  "#00000000"
        RemoveItemDialog{
            id: removeItemDialog
            anchors.fill: parent
            title: "Remove Role!"
            abort.onClicked: {
                removeRoleDialog.close()
            }
            accepted.onClicked: {
                qmlCommand("{\"menuID\":\"removeRole\", \"id\":"+ currentRoleIDsetingup +"}")
                removeRoleDialog.close()
                currentRoleIDsetingup  = 0
            }
        }
    }
    Popup {
        id: selectRoleDialog
        focus: true
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent
        x: Math.round((parent.width - width) / 2)
        y: Math.round((parent.height - height) / 2)
        width: 420
        height: 240
        implicitWidth: 0
        dim: true
        modal: true
        clip: false
//        dragMargin: 0
//        edge: Qt.TopEdge
        Material.background:  "#00000000"
        RemoveItemDialog{
            anchors.fill: parent
            title: "Please confirm to choose this role!"
            abort.onClicked: {
                selectRoleDialog.close()
            }
            accepted.onClicked: {
                listTx.clear()
                qmlCommand("{\"menuID\":\"selectedRole\", \"id\":"+ roleID +"}")
                currentRoleIDSelected = roleID
                selectRoleDialog.close()                
            }
        }
    }

    Rectangle {
        id: rectangle
        width: parent.width*0.3
        height: parent.height
        // color: "#33ffffff"
        color: "#00040404"
        anchors.left: parent.left
        anchors.leftMargin: 0
        GridView {
            id: gridView
            anchors.bottomMargin: 10
            anchors.topMargin: 10
            anchors.rightMargin: 0
            anchors.leftMargin: 0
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
                RoleListButton {
                    height: (gridView.height/row)*0.95
                    width: (gridView.width/column)*0.95
                    anchors.centerIn: parent
                    iconName: name
                    buttonID: index
                    backButtonImage.source: source
                    setfocus: buttonID==currentRoleIDsetingup
                    button.onClicked: {
                        currentRoleIDsetingup = buttonID
                        roleName.text = iconName
                        roleID = currentRoleIDsetingup
                        console.log("roleName.text:" ,roleName.text)
                        console.log("roleID:" ,roleID)
                    }
                }
            }
            model: listRole
        }
    }

    Rectangle {
        id: rectangle1
        width: parent.width*0.7
        height: parent.height
        color: "#19ffffff"
        // color: "#cc26282b"
        anchors.right: parent.right


        ColumnLayout {
            anchors.bottomMargin: 10
            anchors.rightMargin: 10
            anchors.leftMargin: 10
            anchors.fill: parent
            spacing: 0

            Rectangle {
                id: roleHeader
                color: "#cc26282b"     // พื้นหลังตามที่ต้องการ
                radius: 5
                // ถ้าอยากมีเส้นขอบบาง ๆ ใส่บรรทัดล่างนี้ได้
                // border.color: "#33FFFFFF"; border.width: 1

                Layout.fillWidth: true
                // ให้ความสูงอ้างจากคอนเทนต์ด้านใน + มาร์จิน
                implicitHeight: columnLayout2.implicitHeight + 16

                ColumnLayout {
                    id: columnLayout2
                    anchors.fill: parent
                    anchors.margins: 8
                    anchors.leftMargin: 0
                    anchors.rightMargin: 0
                    anchors.topMargin: 0
                    anchors.bottomMargin: 16
                    spacing: 0

                    Text {
                        id: element
                        color: "#ccffffff"
                        text: "New Role"
                        font.family: uiFamily
                        font.pixelSize: 24
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        Layout.preferredHeight: 35
                        Layout.fillWidth: true
                    }

                    RowLayout {
                        spacing: 15
                        Layout.fillWidth: true
                        Layout.preferredHeight: 35

                        Text {
                            id: element1
                            width: 50
                            color: "#ccffffff"
                            text: qsTr("Name")
                            font.family: uiFamily
                            font.pixelSize: 16
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            Layout.fillHeight: true
                            Layout.fillWidth: true
                        }

                        TextField {
                            id: roleName
                            opacity: 0.8
                            verticalAlignment: Text.AlignBottom
                            topPadding: 0
                            bottomPadding: 4
                            placeholderText: "Role Name"
                            font.family: uiFamily
                            font.pointSize: 16
                            Layout.preferredWidth: 555
                            Layout.preferredHeight: 35
                            Layout.fillWidth: true
                        }
                    }
                }
            }


            Rectangle {
                id: rectangle2
                width: 200
                height: 200
                color: "#00ffffff"
                Layout.preferredHeight: 350
                Layout.fillWidth: true

                GridView {
                    id: gridView2
                    anchors.topMargin: 4
                    flow: GridView.FlowLeftToRight
                    cellHeight: height/row2
                    delegate: Item
                    {
                        id: itemMonitor1
                        width: gridView2.cellWidth
                        height: gridView2.cellHeight
                        RoleSelectTxButton {
                            width: (gridView2.width/column2)*0.95
                            height: (gridView2.height/row2)*0.95
                            backButtonImage.source: "images/radioIcon.png"
                            buttonID: index
                            anchors.centerIn: parent
                            iconName: name
                            idSelected :txIdSelected
                            role_ID: roleID
                            rs232Enable: rs232On
                            transmitterIdSelected.currentIndex: checkCurrentTransmitterList(txIdSelected)
                            rs232Button.onClicked: {
                                if ((buttonID == 0) || (buttonID == 1))
                                    rs232On = !rs232On
                                else
                                    rs232On = false
                            }
                            transmitterIdSelected.onCurrentIndexChanged:
                            {
                                txIdSelected = getTransmitterID(transmitterIdSelected.currentIndex)
                            }
                            onRole_IDChanged:
                                transmitterIdSelected.currentIndex = checkCurrentTransmitterList(txIdSelected)
                        }
                    }
                    anchors.leftMargin: 0
                    cellWidth: width/column2
                    anchors.fill: parent
                    anchors.rightMargin: 0
                    clip: true
                    contentHeight: (height/row2)
                    contentWidth: (width/column2)
                    model: listRoleConfig
                }
            }



            ColumnLayout {
                id: columnLayout
                x: 0
                y: 420
                Layout.topMargin: 5
                spacing: 1
                Layout.fillWidth: true
                RowLayout {
                    ToolButton {
                        id: backToroleConf
                        onClicked: {
                            stackView.pop()
                            listView.currentIndex -= 1
                        }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                text: qsTr("Back")
                                font.family: uiFamily
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.top: parent.top
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                                font.capitalization: Font.AllUppercase
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                        Layout.preferredWidth: (rectangle1.width*0.5)-10
                        Layout.preferredHeight: 55
                        Layout.fillHeight: false
                    }

                    ToolButton {
                        id: buttonSaverole
                        onClicked: {
                            if (roleName.text != "")
                            {
                                if (roleID == currentRoleIDSelected)
                                    listTx.clear()
                                var menuID = "";
                                if (roleID == 0)
                                    menuID = "addrole";
                                else
                                    menuID = "updaterole";
                                roleData = "{\"menuID\":\"" + menuID + "\", \"roleID\":" + roleID + ",\"roleName\":\"" + roleName.text
                                        + "\", \"txID1\":" + listRoleConfig.get(0).txIdSelected + ", \"rs232ID1\":\"" + listRoleConfig.get(0).rs232On + "\""
                                        + ", \"txID2\":" + listRoleConfig.get(1).txIdSelected + ", \"rs232ID2\":\"" + listRoleConfig.get(1).rs232On + "\""
                                        + ", \"txID3\":" + listRoleConfig.get(2).txIdSelected
                                        + ", \"txID4\":" + listRoleConfig.get(3).txIdSelected
                                        + ", \"txID5\":" + listRoleConfig.get(4).txIdSelected
                                        + ", \"txID6\":" + listRoleConfig.get(5).txIdSelected
                                        + ", \"txID7\":" + listRoleConfig.get(6).txIdSelected
                                        + ", \"txID8\":" + listRoleConfig.get(7).txIdSelected
                                        + ", \"txID9\":" + listRoleConfig.get(8).txIdSelected
                                        + ", \"txID10\":" + listRoleConfig.get(9).txIdSelected
                                        + ", \"txID11\":" + listRoleConfig.get(10).txIdSelected
                                        + ", \"txID12\":" + listRoleConfig.get(11).txIdSelected
                                        + "}"
                                console.log(menuID,roleData)
                                qmlCommand(roleData)
                                // stackView.pop()
                                listView.currentIndex -= 1
                            }
                            else
                            {
                                roleName.focus = true
                            }
                        }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                text: qsTr("Save")
                                font.family: uiFamily
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.top: parent.top
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                                font.capitalization: Font.AllUppercase
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                        Layout.preferredWidth: (rectangle1.width*0.5)-10
                        Layout.preferredHeight: 55
                        Layout.fillHeight: false
                    }
                    Layout.preferredHeight: 55
                    Layout.fillWidth: true
                }

                RowLayout {
                    ToolButton {
                        id: removerole
                        visible: roleID != 0
                        onClicked: {
                            removeRoleDialog.open()
                        }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                text: qsTr("REMOVE")
                                font.family: uiFamily
                                anchors.fill: parent
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                                font.capitalization: Font.AllUppercase
                            }
                        }
                        Layout.preferredWidth: (rectangle1.width*0.5)-10
                        Layout.preferredHeight: 55
                    }

                    ToolButton {
                        id: selected
                        visible: roleID != 0 & currentRoleIDSelected != roleID
                        onClicked: { selectRoleDialog.open() }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height*0.05
                            anchors.fill: parent
                            Label {
                                text: qsTr("SELECT")
                                font.family: uiFamily
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.top: parent.top
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                                font.pointSize: 14
                                font.capitalization: Font.AllUppercase
                                anchors.horizontalCenter: parent.horizontalCenter
                            }
                        }
                        Layout.preferredWidth: (rectangle1.width*0.5)-10
                        Layout.preferredHeight: 55
                    }
                    Layout.preferredHeight: 55
                    Layout.fillWidth: true
                }
            }

        }
    }
}

/*##^##
Designer {
    D{i:0;height:600;width:1024}D{i:10}
}
##^##*/
