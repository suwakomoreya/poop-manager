import QtQuick

import QtQuick.Controls

import QtQuick.Layouts

ApplicationWindow {

    id: window

    visible: true

    width: 1250

    height: 800

    minimumWidth: 950

    minimumHeight: 600

    title: "API Workbench"

    color: "#111318"

    property color panelColor: "#191c23"

    property color borderColor: "#292e38"

    property color mutedColor: "#858c9b"

    property color accentColor: "#7c8cff"

    property color textColor: "#e5e7eb"

    property string selectedTab: "Headers"

    property string selectedResponseTab: "Pretty"

    // Main layout
    ColumnLayout {

        anchors.fill: parent

        spacing: 0

        // TOP TITLE BAR
        Rectangle {

            Layout.fillWidth: true

            Layout.preferredHeight: 52

            color: "#191c23"

            RowLayout {

                anchors.fill: parent

                anchors.leftMargin: 18

                anchors.rightMargin: 18

                spacing: 16

                Text {

                    text: "◈"

                    color: accentColor

                    font.pixelSize: 23

                }

                Text {

                    text: "API Workbench"

                    color: textColor

                    font.pixelSize: 15

                    font.bold: true

                }

                Rectangle {

                    width: 1

                    Layout.fillHeight: true

                    Layout.margins: 12

                    color: borderColor

                }

                Text {

                    text: "Untitled Request"

                    color: mutedColor

                    font.pixelSize: 12

                }

                Item {

                    Layout.fillWidth: true

                }

                Text {

                    text: "v1.0.0"

                    color: mutedColor

                    font.pixelSize: 11

                }

            }

        }

        // MAIN CONTENT
        RowLayout {

            Layout.fillWidth: true

            Layout.fillHeight: true

            spacing: 0

            // SIDEBAR
            Rectangle {

                Layout.preferredWidth: 235

                Layout.fillHeight: true

                color: "#15181e"

                ColumnLayout {

                    anchors.fill: parent

                    anchors.margins: 14

                    spacing: 16

                    RowLayout {

                        Layout.fillWidth: true

                        Text {

                            text: "WORKSPACE"

                            color: mutedColor

                            font.pixelSize: 10

                            font.bold: true

                            font.letterSpacing: 1.2

                        }

                        Item {

                            Layout.fillWidth: true

                        }

                        Text {

                            text: "+"

                            color: mutedColor

                            font.pixelSize: 19

                        }

                    }

                    // Sidebar navigation
                    Repeater {

                        model: [

                            ["⌕", "Collections"],

                            ["◷", "History"],

                            ["⚙", "Environments"]

                        ]

                        delegate: Rectangle {

                            Layout.fillWidth: true

                            height: 36

                            radius: 5

                            color: "transparent"

                            RowLayout {

                                anchors.fill: parent

                                anchors.leftMargin: 10

                                spacing: 12

                                Text {

                                    text: modelData[0]

                                    color: mutedColor

                                    font.pixelSize: 16

                                }

                                Text {

                                    text: modelData[1]

                                    color: textColor

                                    font.pixelSize: 12

                                }

                            }

                        }

                    }

                    Rectangle {

                        Layout.fillWidth: true

                        height: 1

                        color: borderColor

                    }

                    RowLayout {

                        Layout.fillWidth: true

                        Text {

                            text: "COLLECTIONS"

                            color: mutedColor

                            font.pixelSize: 10

                            font.bold: true

                            font.letterSpacing: 1

                        }

                        Item {

                            Layout.fillWidth: true

                        }

                        Text {

                            text: "+"

                            color: mutedColor

                            font.pixelSize: 18

                        }

                    }

                    // Example collection
                    ColumnLayout {

                        Layout.fillWidth: true

                        spacing: 10

                        Text {

                            text: "▾  My Collection"

                            color: textColor

                            font.pixelSize: 12

                        }

                        Repeater {

                            model: [

                                ["GET", "Get Users"],

                                ["POST", "Create User"],

                                ["PUT", "Update User"],

                                ["DELETE", "Delete User"]

                            ]

                            delegate: RowLayout {

                                Layout.leftMargin: 20

                                Layout.fillWidth: true

                                spacing: 8

                                Text {

                                    text: modelData[0]

                                    color: modelData[0] === "GET" ? "#55c99a" :

                                        modelData[0] === "POST" ? "#e8bd65" :

                                           modelData[0] === "PUT" ? '#0f2b79' :

                                           "#e87979"

                                    font.pixelSize: 9

                                    font.bold: true

                                    Layout.preferredWidth: 42

                                }

                                Text {

                                    text: modelData[1]

                                    color: mutedColor

                                    font.pixelSize: 11

                                }

                            }

                        }

                    }

                    Item {

                        Layout.fillHeight: true

                    }

                    Rectangle {

                        Layout.fillWidth: true

                        height: 1

                        color: borderColor

                    }

                    Text {

                        text: "LOCAL WORKSPACE"

                        color: mutedColor

                        font.pixelSize: 10

                    }

                }

            }

            // RIGHT WORKSPACE
            ColumnLayout {

                Layout.fillWidth: true

                Layout.fillHeight: true

                spacing: 0

                // REQUEST BAR
                Rectangle {

                    Layout.fillWidth: true

                    Layout.preferredHeight: 75

                    color: "#191c23"

                    RowLayout {

                        anchors.fill: parent

                        anchors.margins: 14

                        spacing: 10

                        ComboBox {

                            id: methodSelector

                            Layout.preferredWidth: 105

                            model: ["GET", "POST", "PUT", "PATCH", "DELETE"]

                            currentIndex: 0

                            background: Rectangle {

                                color: "#222731"

                                radius: 5

                                border.color: borderColor

                            }

                            contentItem: Text {

                                text: methodSelector.displayText

                                color: "#55c99a"

                                font.pixelSize: 12

                                font.bold: true

                                verticalAlignment: Text.AlignVCenter

                                leftPadding: 10

                            }

                            delegate: ItemDelegate {

                                width: methodSelector.width

                                contentItem: Text {

                                    text: modelData

                                    color: textColor

                                    font.pixelSize: 12

                                }

                            }

                        }

                        TextField {

                            id: urlField

                            Layout.fillWidth: true

                            Layout.preferredHeight: 39

                            placeholderText: "Enter request URL..."

                            text: "https://jsonplaceholder.typicode.com/users"

                            color: textColor

                            font.pixelSize: 12

                            selectByMouse: true

                            background: Rectangle {

                                color: "#111318"

                                radius: 5

                                border.color: urlField.activeFocus

                                               ? accentColor : borderColor

                            }

                        }

                        Button {

                            text: "Send"

                            Layout.preferredWidth: 90

                            Layout.preferredHeight: 39

                            background: Rectangle {

                                color: "#6578e8"

                                radius: 5

                            }

                            contentItem: Text {

                                text: "Send  →"

                                color: "white"

                                font.bold: true

                                font.pixelSize: 12

                                horizontalAlignment: Text.AlignHCenter

                                verticalAlignment: Text.AlignVCenter

                            }

                        }

                    }

                }

                // REQUEST EDITOR
                ColumnLayout {

                    Layout.fillWidth: true

                    Layout.fillHeight: true

                    spacing: 0

                    Rectangle {

                        Layout.fillWidth: true

                        Layout.preferredHeight: 44

                        color: panelColor

                        RowLayout {

                            anchors.fill: parent

                            anchors.leftMargin: 14

                            spacing: 20

                            Repeater {

                                model: [

                                    "Params",

                                    "Headers",

                                    "Body",

                                    "Authorization"

                                ]

                                delegate: Item {

                                    Layout.preferredHeight: 44

                                    implicitWidth: tabText.implicitWidth + 4

                                    Text {

                                        id: tabText

                                        anchors.centerIn: parent

                                        text: modelData

                                        color: selectedTab === modelData

                                               ? textColor : mutedColor

                                        font.pixelSize: 12

                                        font.bold: selectedTab === modelData

                                    }

                                    Rectangle {

                                        anchors.bottom: parent.bottom

                                        width: parent.width

                                        height: 2

                                        color: selectedTab === modelData

                                               ? accentColor : "transparent"

                                    }

                                    MouseArea {

                                        anchors.fill: parent

                                        onClicked: selectedTab = modelData

                                    }

                                }

                            }

                        }

                    }

                    // REQUEST CONTENT
                    Rectangle {

                        Layout.fillWidth: true

                        Layout.fillHeight: true

                        color: "#111318"

                        ColumnLayout {

                            anchors.fill: parent

                            anchors.margins: 18

                            spacing: 12

                            Text {

                                text: selectedTab === "Headers" ?

                                      "Request Headers" :

                                      selectedTab === "Body" ?

                                      "Request Body" :

                                      selectedTab === "Params" ?

                                      "Query Parameters" :

                                      "Authorization"

                                color: textColor

                                font.pixelSize: 13

                                font.bold: true

                            }

                            Text {

                                text: selectedTab === "Body" ?

                                      "Configure your request payload." :

                                      "Configure your request settings."

                                color: mutedColor

                                font.pixelSize: 11

                            }

                            // Example key/value editor

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 36
                visible: selectedTab !== "Body"
                color: "#191c23"
                radius: 4

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    spacing: 0

                    Text {
                        text: "KEY"
                        color: mutedColor
                        Layout.fillWidth: true
                        font.pixelSize: 10
                    }

                    Text {
                        text: "VALUE"
                        color: mutedColor
                        Layout.fillWidth: true
                        font.pixelSize: 10
                    }

                    Text {
                        text: "ENABLED"
                        color: mutedColor
                        font.pixelSize: 10
                    }
                }
            }

            TextArea {
                Layout.fillWidth: true
                Layout.fillHeight: true
                visible: selectedTab === "Body"

                text: '{\n    "name": "John",\n    "email": "john@example.com"\n}'
                color: "#b8c6e3"
                font.family: "Consolas"
                font.pixelSize: 12
                wrapMode: TextEdit.NoWrap

                background: Rectangle {
                    color: "#191c23"
                    radius: 5
                    border.color: borderColor
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                visible: selectedTab !== "Body"
                spacing: 8

                Repeater {
                    model: 3

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        CheckBox {
                            checked: true
                        }

                        TextField {
                            Layout.fillWidth: true
                            placeholderText: "Key"
                            color: textColor
                        }

                        TextField {
                            Layout.fillWidth: true
                            placeholderText: "Value"
                            color: textColor
                        }
                    }
                }

                Button {
                    text: "+ Add"
                    Layout.alignment: Qt.AlignLeft
                }

                Item {
                    Layout.fillHeight: true
                }
            }

                        }

                    }

                    // RESPONSE HEADER
                    Rectangle {

                        Layout.fillWidth: true

                        Layout.preferredHeight: 44

                        color: panelColor

                        RowLayout {

                            anchors.fill: parent

                            anchors.leftMargin: 16

                            anchors.rightMargin: 16

                            Text {

                                text: "RESPONSE"

                                color: textColor

                                font.pixelSize: 11

                                font.bold: true

                                font.letterSpacing: 1

                            }

                            Item {

                                Layout.fillWidth: true

                            }

                            Text {

                                text: "Status: —"

                                color: mutedColor

                                font.pixelSize: 11

                            }

                            Text {

                                text: "Time: —"

                                color: mutedColor

                                font.pixelSize: 11

                            }

                            Text {

                                text: "Size: —"

                                color: mutedColor

                                font.pixelSize: 11

                            }

                        }

                    }

                    // RESPONSE VIEWER
                    Rectangle {

                        Layout.fillWidth: true

                        Layout.preferredHeight: 240

                        color: "#111318"

                        ColumnLayout {

                            anchors.fill: parent

                            spacing: 0

                            RowLayout {

                                Layout.fillWidth: true

                                Layout.preferredHeight: 40

                                Layout.leftMargin: 15

                                spacing: 18

                                Repeater {

                                    model: ["Pretty", "Raw", "Headers"]

                                    delegate: Item {

                                        implicitWidth: responseTab.implicitWidth + 4

                                        Layout.fillHeight: true

                                        Text {

                                            id: responseTab

                                            anchors.centerIn: parent

                                            text: modelData

                                            color: selectedResponseTab === modelData

                                                   ? textColor : mutedColor

                                            font.pixelSize: 11

                                        }

                                        MouseArea {

                                            anchors.fill: parent

                                            onClicked: selectedResponseTab = modelData

                                        }

                                    }

                                }

                            }

                            Rectangle {

                                Layout.fillWidth: true

                                height: 1

                                color: borderColor

                            }

                            ScrollView {

                                Layout.fillWidth: true

                                Layout.fillHeight: true

                                TextArea {

                                    readOnly: true

                                    text: "// Response will appear here..."

                                    color: "#9ba8bf"

                                    font.family: "Consolas"

                                    font.pixelSize: 12

                                    wrapMode: TextEdit.NoWrap

                                    background: null

                                }

                            }

                        }

                    }

                }

            }

        }

        // BOTTOM STATUS BAR
        Rectangle {

            Layout.fillWidth: true

            Layout.preferredHeight: 27

            color: "#191c23"

            RowLayout {

                anchors.fill: parent

                anchors.leftMargin: 12

                anchors.rightMargin: 12

                Text {

                    text: "● Ready"

                    color: "#55c99a"

                    font.pixelSize: 10

                }

                Item {

                    Layout.fillWidth: true

                }

                Text {

                    text: "C++17  |  libcurl  |  Qt Quick"

                    color: mutedColor

                    font.pixelSize: 10

                }

            }

        }

    }

}
