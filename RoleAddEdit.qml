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
    Component.onCompleted: {
        console.log("currentRoleIDsetingup", currentRoleIDsetingup)
        if (currentRoleIDsetingup == 0) {
            roleName.text = ""
            roleName.placeholderText = "Role Name"
            roleID = currentRoleIDsetingup
            listRoleConfig.get(0).txIdSelected = 0
            // listRoleConfig.get(0).rs232On = false
            listRoleConfig.get(1).txIdSelected = 0
            // listRoleConfig.get(1).rs232On = false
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
            transmitterIdSelected.currentIndex = 0
        } else {
            element.text = "Edit role"
            var currentroleIndex = checkCurrentRoleList(currentRoleIDsetingup)
            console.log("currentRoleIDsetingup", currentRoleIDsetingup)
            roleName.text = listRole.get(currentroleIndex).name
            roleID = currentRoleIDsetingup
            listRoleConfig.get(0).txIdSelected = listRole.get(
                        currentroleIndex).txId1
            // listRoleConfig.get(0).rs232On = listRole.get(
            //             currentroleIndex).rs232Id1
            listRoleConfig.get(1).txIdSelected = listRole.get(
                        currentroleIndex).txId2
            // listRoleConfig.get(1).rs232On = listRole.get(
            //             currentroleIndex).rs232Id2
            listRoleConfig.get(2).txIdSelected = listRole.get(
                        currentroleIndex).txId3
            listRoleConfig.get(3).txIdSelected = listRole.get(
                        currentroleIndex).txId4
            listRoleConfig.get(4).txIdSelected = listRole.get(
                        currentroleIndex).txId5
            listRoleConfig.get(5).txIdSelected = listRole.get(
                        currentroleIndex).txId6
            listRoleConfig.get(6).txIdSelected = listRole.get(
                        currentroleIndex).txId7
            listRoleConfig.get(7).txIdSelected = listRole.get(
                        currentroleIndex).txId8
            listRoleConfig.get(8).txIdSelected = listRole.get(
                        currentroleIndex).txId9
            listRoleConfig.get(9).txIdSelected = listRole.get(
                        currentroleIndex).txId10
            listRoleConfig.get(10).txIdSelected = listRole.get(
                        currentroleIndex).txId11
            listRoleConfig.get(11).txIdSelected = listRole.get(
                        currentroleIndex).txId12
            listRoleConfig.get(12).txIdSelected = listRole.get(
                        currentroleIndex).txId13
            listRoleConfig.get(13).txIdSelected = listRole.get(
                        currentroleIndex).txId14
            listRoleConfig.get(14).txIdSelected = listRole.get(
                        currentroleIndex).txId15
            listRoleConfig.get(15).txIdSelected = listRole.get(
                        currentroleIndex).txId16
            console.log("listRoleConfig.get(0).txIdSelected",
                        listRoleConfig.get(0).txIdSelected)
            console.log("listRoleConfig.get(1).txIdSelected",
                        listRoleConfig.get(1).txIdSelected)
            // console.log("listRoleConfig.get(0).rs232On",
            //             listRoleConfig.get(0).rs232On)
            // console.log("listRoleConfig.get(1).rs232On",
            //             listRoleConfig.get(1).rs232On)
        }
    }

    onRoleIDChanged: {
        if (roleID == 0) {
            roleName.text = ""
            element.text = "New role"

            for (var i = 0; i < 16; i++)
                listRoleConfig.setProperty(i, "txIdSelected", 0)
        } else {
            element.text = "Edit role"
            reloadRoleConfigFromRoleId(roleID)
        }
    }

    function reloadRoleConfigFromRoleId(targetRoleId) {
        var currentroleIndex = checkCurrentRoleList(targetRoleId)
        if (currentroleIndex < 0) {
            console.log("[RoleAddEdit] reloadRoleConfigFromRoleId: role not found", targetRoleId)
            return
        }

        roleName.text = listRole.get(currentroleIndex).name

        for (var i = 0; i < 16; i++) {
            var txKey = "txId" + (i + 1)
            var txVal = Number(listRole.get(currentroleIndex)[txKey]) || 0
            listRoleConfig.setProperty(i, "txIdSelected", txVal)
            console.log("[RoleAddEdit] reload slot", i, txKey, "=", txVal)
        }
    }

    Connections {
        target: window
        enabled: window !== null

        function onRoleDataUpdated(updatedRoleId) {
            console.log("[RoleAddEdit] onRoleDataUpdated", updatedRoleId,
                        "current roleID =", roleID,
                        "currentRoleIDsetingup =", currentRoleIDsetingup)

            if (Number(updatedRoleId) === Number(roleID) ||
                Number(updatedRoleId) === Number(currentRoleIDsetingup)) {
                reloadRoleConfigFromRoleId(updatedRoleId)
            }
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
        Material.background: "#00000000"
        RemoveItemDialog {
            id: removeItemDialog
            anchors.fill: parent
            title: "Remove Role!"
            abort.onClicked: {
                removeRoleDialog.close()
            }
            accepted.onClicked: {
                qmlCommand("{\"menuID\":\"removeRole\", \"id\":" + currentRoleIDsetingup + "}")
                removeRoleDialog.close()
                currentRoleIDsetingup = 0
                roleName.text = ""
                element.text = "New role"

                for (var i = 0; i < 16; i++)
                    listRoleConfig.setProperty(i, "txIdSelected", 0)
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
        Material.background: "#00000000"
        RemoveItemDialog {
            anchors.fill: parent
            title: "Please confirm to choose this role!"
            abort.onClicked: {
                selectRoleDialog.close()
            }
            accepted.onClicked: {
                listTx.clear()
                qmlCommand("{\"menuID\":\"selectedRole\", \"id\":" + roleID + "}")
                currentRoleIDSelected = roleID
                selectRoleDialog.close()
            }
        }
    }

    Rectangle {
        id: rectangle
        width: parent.width * 0.3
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
            contentHeight: (height / row)
            contentWidth: (width / column)
            cellHeight: height / row
            cellWidth: width / column
            delegate: Item {
                id: itemMonitor
                height: gridView.cellHeight
                width: gridView.cellWidth
                RoleListButton {
                    height: (gridView.height / row) * 0.95
                    width: (gridView.width / column) * 0.95
                    anchors.centerIn: parent
                    iconName: name
                    buttonID: index
                    backButtonImage.source: source
                    setfocus: buttonID == currentRoleIDsetingup
                    button.onClicked: {
                        currentRoleIDsetingup = buttonID
                        roleName.text = iconName
                        roleID = currentRoleIDsetingup
                        console.log("roleName.text:", roleName.text)
                        console.log("roleID:", roleID)
                    }
                }
            }
            model: listRole
        }
    }

    Rectangle {
        id: rectangle1
        width: parent.width * 0.7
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
                color: "#cc26282b" // พื้นหลังตามที่ต้องการ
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
                    anchors.fill: parent
                    anchors.topMargin: 4
                    flow: GridView.FlowLeftToRight
                    clip: true

                    cellWidth:  width/column2
                    cellHeight: height/row2

                    contentHeight: (height/row2)     // ของเดิมที่คุณตั้งไว้ก็ได้
                    contentWidth:  (width/column2)

                    model: listRoleConfig

                    delegate: Item {
                        id: itemMonitor1
                        width:  gridView2.cellWidth
                        height: gridView2.cellHeight

                        RoleSelectTxButton {
                            id: roleBtn
                            width:  (gridView2.width/column2)*0.95
                            height: (gridView2.height/row2)*0.95
                            anchors.centerIn: parent
                            backButtonImage.source: "images/radioIcon.png"
                            buttonID: index
                            iconName: name
                            idSelected: txIdSelected
                            role_ID: roleID
                            // rs232Enable: rs232On

                            // transmitterIdSelected.currentIndex: checkCurrentTransmitterList(txIdSelected)

                            // // transmitterIdSelected.onCurrentIndexChanged: {
                            // //     txIdSelected = getTransmitterID(transmitterIdSelected.currentIndex)
                            // // }
                            // onRole_IDChanged: {
                            //     transmitterIdSelected.currentIndex = txIdSelected
                            // }
                        }

                        Connections {
                            target: roleBtn

                            function onTxSelected(txId) {
                                console.log("[Connections.onTxSelected] slot =", index, "txId =", txId)
                                listRoleConfig.setProperty(index, "txIdSelected", txId)
                            }
                        }
                    }

                    // เผื่อมี inertia, ให้ส่งสัญญาณเปลี่ยน opacity นุ่มๆ
                    Behavior on contentY { NumberAnimation { duration: 120 } }
                }

                // ========== HINT ด้านบน ==========
                Rectangle {
                    id: hintTop
                    anchors.top: parent.top
                    width: parent.width
                    height: 44
                    visible: gridView2.contentY > 0    // โชว์เมื่อมีของอยู่ “ด้านบน”
                    opacity: visible ? 1 : 0
                    z: 10
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#80000000" }  // ทึบด้านบน
                        GradientStop { position: 1.0; color: "#00000000" }  // จางลงข้างล่าง
                    }

                    // ลูกศรขึ้น
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        text: "↑"
                        font.pixelSize: 18
                        color: "white"
                        opacity: 0.8
                    }

                    // คลิกเพื่อเลื่อนไปข้างบนทีละ "หน้า"
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            const page = gridView2.height * 0.9;
                            gridView2.contentY = Math.max(0, gridView2.contentY - page);
                        }
                    }
                    Behavior on opacity { NumberAnimation { duration: 150 } }
                }

                // ========== HINT ด้านล่าง ==========
                Rectangle {
                    id: hintBottom
                    anchors.bottom: parent.bottom
                    width: parent.width
                    height: 44
                    // โชว์เมื่อยังมีของ “ด้านล่าง”
                    visible: gridView2.contentY + gridView2.height < gridView2.contentHeight - 0.5
                    opacity: visible ? 1 : 0
                    z: 10
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#00000000" }  // จางด้านบน
                        GradientStop { position: 1.0; color: "#80000000" }  // ทึบด้านล่าง
                    }

                    // ลูกศรลง
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.verticalCenter: parent.verticalCenter
                        text: "↓"
                        font.pixelSize: 18
                        color: "white"
                        opacity: 0.8
                    }

                    // คลิกเพื่อเลื่อนไปล่างทีละ "หน้า"
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            const page = gridView2.height * 0.9;
                            const maxY = Math.max(0, gridView2.contentHeight - gridView2.height);
                            gridView2.contentY = Math.min(maxY, gridView2.contentY + page);
                        }
                    }
                    Behavior on opacity { NumberAnimation { duration: 150 } }
                }

                // ========== แถบบอกการเลื่อน (ทางเลือก เสริมได้) ==========
                ScrollIndicator.vertical: ScrollIndicator { }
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
                            radius: height * 0.05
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
                        Layout.preferredWidth: (rectangle1.width * 0.5) - 10
                        Layout.preferredHeight: 55
                        Layout.fillHeight: false
                    }

                    ToolButton {
                        id: buttonSaverole
                        onClicked: {
                            if (roleName.text != "") {
                                if (roleID == currentRoleIDSelected)
                                    listTx.clear()
                                var menuID = ""
                                if (roleID == 0)
                                    menuID = "addrole"
                                else
                                    menuID = "updaterole"
                                roleData = "{\"menuID\":\"" + menuID + "\", \"roleID\":" + roleID + ",\"roleName\":\"" + roleName.text + "\", \"txID1\":" + listRoleConfig.get(
                                            0).txIdSelected + ", \"rs232ID1\":\"" + listRoleConfig.get(0).rs232On + "\"" + ", \"txID2\":" + listRoleConfig.get(1).txIdSelected + ", \"rs232ID2\":\"" + listRoleConfig.get(1).rs232On + "\"" + ", \"txID3\":" + listRoleConfig.get(2).txIdSelected + ", \"txID4\":" + listRoleConfig.get(3).txIdSelected + ", \"txID5\":" + listRoleConfig.get(4).txIdSelected + ", \"txID6\":" + listRoleConfig.get(5).txIdSelected + ", \"txID7\":" + listRoleConfig.get(6).txIdSelected + ", \"txID8\":" + listRoleConfig.get(7).txIdSelected + ", \"txID9\":" + listRoleConfig.get(
                                            8).txIdSelected + ", \"txID10\":" + listRoleConfig.get(9).txIdSelected + ", \"txID11\":" + listRoleConfig.get(10).txIdSelected + ", \"txID12\":"
                                        + listRoleConfig.get(11).txIdSelected + "}"
                                console.log(menuID, roleData)
                                qmlCommand(roleData)
                                // stackView.pop()
                                listView.currentIndex -= 1
                            } else {
                                roleName.focus = true
                            }
                        }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height * 0.05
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
                        Layout.preferredWidth: (rectangle1.width * 0.5) - 10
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
                            radius: height * 0.05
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
                        Layout.preferredWidth: (rectangle1.width * 0.5) - 10
                        Layout.preferredHeight: 55
                    }

                    ToolButton {
                        id: selected
                        visible: roleID != 0 & currentRoleIDSelected != roleID
                        onClicked: {
                            selectRoleDialog.open()
                        }
                        contentItem: Rectangle {
                            color: "#cc26282b"
                            radius: height * 0.05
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
                        Layout.preferredWidth: (rectangle1.width * 0.5) - 10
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
    D{i:0;height:600;width:1024}
}
##^##*/

