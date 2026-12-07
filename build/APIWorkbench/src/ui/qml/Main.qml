
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    visible: true
    width: 700
    height: 565
    minimumWidth: 560
    minimumHeight: 480
    title: "API Workbench"
    color: "#0b1017"

    property color panelColor: "#151d28"
    property color borderColor: "#2a3747"
    property color mutedColor: "#91a0b5"
    property color accentColor: "#8be9a8"
    property color textColor: "#e8eef5"
    property string selectedTab: "Params"
    property string selectedResponseTab: "Body"
    property string grow: ""

    ListModel {
        id: paramsModel
        ListElement { key: ""; value: "" }
    }

    ListModel {
        id: headersModel
        ListElement { key: ""; value: "" }
    }

    function rowsFromModel(model) {
        const rows = []

        for (let i = 0; i < model.count; i++) {
            const row = model.get(i)

            if (row.key.trim() !== "" || row.value.trim() !== "") {
                rows.push({ key: row.key, value: row.value })
            }
        }

        return rows
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 66
            color: "#0f1620"

            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8

                ComboBox {
                    id: methodSelector
                    Layout.preferredWidth: 160
                    Layout.preferredHeight: 34
                    model: ["GET", "POST", "PUT", "PATCH", "DELETE"]
                    currentIndex: 0

                    background: Rectangle {
                        color: "#202B38"
                        radius: 7
                        border.width: 1
                        border.color: methodSelector.activeFocus ? accentColor : borderColor
                    }

                    contentItem: Text {
                        text: methodSelector.displayText
                        color: textColor
                        font.pixelSize: 12
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 9
                    }

                    indicator: Text {
                        text: "v"
                        color: mutedColor
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    delegate: ItemDelegate {
                        width: methodSelector.width
                        highlighted: methodSelector.highlightedIndex === index

                        background: Rectangle {
                            color: highlighted ? "#263445" : "#151d28"
                        }

                        contentItem: Text {
                            text: modelData
                            color: textColor
                            font.pixelSize: 12
                            verticalAlignment: Text.AlignVCenter
                            leftPadding: 9
                        }
                    }
                }

                TextField {
                    id: urlfield
                    Layout.fillWidth: true
                    Layout.preferredHeight: 34
                    placeholderText: ""
                    color: textColor
                    placeholderTextColor: mutedColor
                    font.pixelSize: 12
                    selectByMouse: true

                    background: Rectangle {
                        color: "#202b38"
                        radius: 7
                        border.width: 1
                        border.color: urlfield.activeFocus ? accentColor : borderColor
                    }
                }

                Button {
                    text: "Send"
                    Layout.preferredWidth: 62
                    Layout.preferredHeight: 34

                    onClicked: requestController.sendRequest(
                        methodSelector.currentText,
                        urlfield.text,
                        rowsFromModel(paramsModel),
                        rowsFromModel(headersModel),
                        requestBody.text
                    )

                    background: Rectangle {
                        radius: 7
                        color: parent.down ? "#65c995" :
                               parent.hovered ? "#A1f0b8" : accentColor
                        opacity: parent.enabled ? 1.0 : 0.55
                    }

                    contentItem: Text {
                        text: "Send"
                        color: "#102018"
                        font.pixelSize: 12
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            color: "#0b1017"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                spacing: 18

                Repeater {
                    model: ["Params", "Headers", "Body"]

                    delegate: Item {
                        Layout.preferredWidth: tabLabel.implicitWidth + 4
                        Layout.fillHeight: true

                        Text {
                            id: tabLabel
                            anchors.centerIn: parent
                            text: modelData
                            color: selectedTab === modelData ? textColor : mutedColor
                            font.pixelSize: 13
                            font.bold: selectedTab === modelData
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            width: parent.width
                            height: 2
                            color: selectedTab === modelData ? accentColor : "transparent"
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: selectedTab = modelData
                        }
                    }
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 150
            Layout.leftMargin: 12
            Layout.rightMargin: 12
            spacing: 10

            Text {
                text: "request configuration"
                color: textColor
                font.pixelSize: 14
                font.bold: true
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumHeight: 104
                color: panelColor
                radius: 5

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 5

                    RowLayout {
                        Layout.fillWidth: true
                        visible: selectedTab !== "Body"

                        Text {
                            text: "key"
                            color: mutedColor
                            font.pixelSize: 11
                            Layout.fillWidth: true
                        }

                        Text {
                            text: "value"
                            color: mutedColor
                            font.pixelSize: 11
                            Layout.fillWidth: true
                        }

                        Item {
                            Layout.preferredWidth: 24
                        }
                    }

                    ListView {
                        id: requestRows
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        visible: selectedTab !== "Body"
                        clip: true
                        spacing: 4
                        model: selectedTab === "Params" ? paramsModel : headersModel

                        delegate: RowLayout {
                            width: requestRows.width
                            height: 30
                            spacing: 6

                            TextField {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 29
                                text: model.key
                                placeholderText: "key"
                                color: textColor
                                placeholderTextColor: mutedColor
                                font.pixelSize: 11
                                selectByMouse: true
                                onTextEdited: requestRows.model.setProperty(index, "key", text)

                                background: Rectangle {
                                    color: "#202b38"
                                    radius: 5
                                    border.width: 1
                                    border.color: borderColor
                                }
                            }

                            TextField {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 29
                                text: model.value
                                placeholderText: "value"
                                color: textColor
                                placeholderTextColor: mutedColor
                                font.pixelSize: 11
                                selectByMouse: true
                                onTextEdited: requestRows.model.setProperty(index, "value", text)

                                background: Rectangle {
                                    color: "#202b38"
                                    radius: 5
                                    border.width: 1
                                    border.color: borderColor
                                }
                            }

                            Button {
                                Layout.preferredWidth: 24
                                Layout.preferredHeight: 27
                                text: "-"

                                onClicked: {
                                    const activeModel = requestRows.model
                                    activeModel.remove(index)

                                    if (activeModel.count === 0) {
                                        activeModel.append({ "key": "", "value": "" })
                                    }
                                }
                            }
                        }
                    }

                    TextArea {
                        id: requestBody
                        visible: selectedTab === "Body"
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        color: textColor
                        placeholderText: ""
                        font.family: "Consolas"
                        font.pixelSize: 11
                        wrapMode: TextEdit.NoWrap
                        selectByMouse: true

                        background: Rectangle {
                            color: "#202b38"
                            radius: 5
                            border.width: 1
                            border.color: borderColor
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        visible: selectedTab !== "Body"

                        Item {
                            Layout.fillWidth: true
                        }

                        Button {
                            Layout.preferredWidth: 28
                            Layout.preferredHeight: 25
                            text: "+"
                            onClicked: requestRows.model.append({ "key": "", "value": "" })
                        }
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 44
            color: "#0b1017"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12

                Text {
                    text: "response"
                    color: textColor
                    font.pixelSize: 14
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    radius: 10
                    color: "#123323"
                    Layout.preferredHeight: 20
                    Layout.preferredWidth: 50

                    Text {
                        anchors.centerIn: parent
                        text: requestController.loading
                              ? "..."
                              : requestController.statusCode > 0
                                ? (requestController.statusCode === 200
                                   ? "200 OK" : String(requestController.statusCode))
                                : "-"
                        color: accentColor
                        font.pixelSize: 10
                    }
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: 12
            Layout.rightMargin: 12
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                spacing: 14

                Repeater {
                    model: ["Body", "Headers", "Raw"]

                    delegate: Item {
                        Layout.preferredWidth: responseTabLabel.implicitWidth
                        Layout.preferredHeight: 25

                        Text {
                            id: responseTabLabel
                            anchors.centerIn: parent
                            text: modelData
                            color: selectedResponseTab === modelData ? textColor : mutedColor
                            font.pixelSize: 11
                            font.bold: selectedResponseTab === modelData
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: selectedResponseTab = modelData
                        }
                    }
                }
            }

            Text {
                text: "JSON RESPONSE"
                color: mutedColor
                font.pixelSize: 10
                Layout.leftMargin: 10
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.margins: 10
                radius: 10
                color: "#202b38"
                border.width: 1
                border.color: borderColor

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "</>"
                            color: accentColor
                            font.pixelSize: 13
                        }

                        Text {
                            text: "JSON"
                            color: textColor
                            font.pixelSize: 12
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                        Text {
                            text: grow
                            color: mutedColor
                            font.pixelSize: 15
                        }

                        Text {
                            text: "O"
                            color: mutedColor
                            font.pixelSize: 17
                        }
                    }

                    TextArea {
                        id: responseOutput
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        readOnly: true

                        text: selectedResponseTab === "Headers"
                              ? requestController.responseHeaders
                              : selectedResponseTab === "Raw"
                                ? requestController.rawResponseBody
                                : requestController.responseBody

                        color: textColor
                        font.family: "Consolas"
                        font.pixelSize: 11
                        wrapMode: TextEdit.NoWrap
                        background: null
                        selectByMouse: true
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 34
            color: "#0f1620"

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12

                Text {
                    text: requestController.errorMessage !== ""
                          ? "status: Error"
                          : requestController.statusCode > 0
                            ? "status: " + requestController.statusCode
                            : requestController.loading ? "status: Sending" : "status: Ready"
                    color: mutedColor
                    font.pixelSize: 10
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    text: "time: " + requestController.responseTimeMs + " ms"
                    color: mutedColor
                    font.pixelSize: 10
                }
            }
        }
    }
}
