
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow{
    id: window
    visible:true
    width: 700
    height: 565
    minimumWidth: 560
    minimumHeight: 480
    title: "API workbench"
    color: "#0b1017"

    property color panelColor: "#151d28"
    property color borderColor: "#2a3747"
    property color mutedColor: "#91a0b5"
    property color accentColor: "#8be9a8"
    property color textColor: "#e8eef5"
    property string selectedTab: "Params"
    property string selectedResponseTab: "Body"

    //mainlayout
    ColumnLayout{
        anchors.fill: parent
        spacing:0

        //request bar
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight:66
            color: "#0f1620"
            RowLayout{
                anchors.fill: parent
                anchors.margins:10
                spacing: 8
                //select api request method
                ComboBox {
                    id: methodSelector
                    Layout.preferredWidth:160
                    Layout.preferredHeight:34
                    model: ["GET", "POST", "PUT", "PATCH", "DELETE"]
                    currentIndex:0

                    background: Rectangle{
                        color: "#202B38"
                        radius:7
                        border.width:1
                        border.color: methodSelector.activeFocus ? accentcolor : borderColor
                    }

                    contentItem: Text{
                        text: methodSelctor.displayText
                        color: textColor
                        font.pixelSize: 12
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 9
                    }

                    indicator: Text{
                        text: "v"
                        color: mutedColor
                        anchors.right: parent.right
                        anchors.rightMargin: 10
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    delegate: ItemDelegate{
                        width: methodSelector.width
                        highlighted: methodSelector.highlightedIndex === index
                        background: Rectangle{
                            color: highlighted ? "#263445" : "#151d28"
                        }
                        contentItem: Text{
                            text:modelData
                            color:textColor
                            font.pixelSize:12
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
                //url 
                TextField {
                    id: urlfield
                    Layout.fillWidth: true
                    Layout.preferredHeight: 34
                    placeholderText: ""
                    color: textColor
                    placeholderTextColor: mutedColor
                    font.pixelSize: 12
                    selectByMouse: true
                    background: Rectangle{
                        color: "#202b38"
                        radius:7
                        border.width: 1
                        border.color: urlField.activeFocus ? accentColor : borderColor
                    }
                }
                Button{
                    text: "Send"
                    Layout.preferredWidth: 62
                    Layout.preferredHeight: 34

                    background: Rectangle{
                        radius:7
                        color: parent.down ? "#65c995":
                        parent.hovered ? "A1F0B8" : accentColor
                    }
                    contentItem: Text{
                        text: "Send"
                        color: "#102018"
                        font.pixelSize: 12
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: text.AlignVCenter
                    }
                }
            }
        }

        //requesteditor
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            color: "#0b1017"
            RowLayout{
                anchors.fill: parent
                anchors.leftMargin: 12
                spacing:18
                Repeater { // choose what to alter
                    model: ["Params", "Headers", "Body"]
                    delegate: Item{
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
                            height:2
                            color: selectedTab === modelData ? accentColor: "transparent"
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: selectedTab = modelData
                        }
                    }
                }
            }
        }
        //request content
        ColumnLayout{
            Layout.fillWidth: true
            Layout.preferredHeight: 135
            Layout.leftMargin: 12
            Layout.rightMargin:12
            spacing:10
            Text{
                text: "request configuration"
                color: textColor
                font.pixelSize: 14
                font.bold: true
                Rectangle{
                    Layout.fillWidth: true
                    Layout.preferredHeight:38
                    color: panelColor
                    radius:5

                    RowLayout{
                        anchors.fill: parent
                        anchors.leftMargin:9
                        anchors.rightMargin:9
                        spacing: 8
                        
                        Text{
                            text: "Key"
                            color: mutedColor
                            font.pixelSize: 11
                            Layout.fillWidth: true
                        }
                        Text{
                            text: "Value"
                            color: mutedColor
                            font.pixelSize: 11
                            Layout.fillWidth: true
                        }
                    }
                }
            }
            Rectangle{
                Layout.fillWidth: true
                height:1
                color: borderColor
            }
            //response header
            Rectangle{
                Layout.fillWidth: true
                Layout.preferredHeight:48
                color: "#0b1017"
                RowLayout{
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12

                }

                Text{
                    text: "Response"
                    color: textColor
                    font.pixelSize: 14
                    font.bold: true
                }
                Item{
                    Layout.fillWidth: true

                }

                Rectangle{
                    radius:10
                    color: "#123323"
                    Layout.preferredWidth: 50
                    Layout.preferredHeight: 20

                    Text{
                        anchors.centerIn:parent
                        text: "200 OK" //response code
                        color: accentColor
                        font.pixelSize:10
                    }
                }
            }
        }
        //response viewer
        ColumnLayout{
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.leftMargin: 12
            Layout.rightMargin: 12
            spacing: 10
            RowLayout{
                Layout.fillWidth: true
                spacing:14

                Repeater {
                    model: ["Body", "Headers", "Raw"]
                    delegate: Item{
                        Layout.preferredWidth: responseTabLabel.implicitWidth
                        Layout.preferredHeight: 25
                        Text{
                            id: responseTabLabel
                            anchors.centerIn: parent
                            text: modelData
                            color: selctedResponseTab === modelData ? textColor : mutedColor
                            font.pixelSize: 11
                            font.bold: selectedResponseTab === ModelData
                        }

                        MouseArea{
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
            Rectangle{
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.margins: 10
                radius: 10
                color: "#202b38"
                border.width: 1
                border.color: borderColor

                ColumnLayout{
                    anchors.fill: parent
                    anchors.margins : 16
                    spacing: 12
                    RowLayout{
                        Layout.fillWidth: true
                        Text{
                            text: "</>"
                            color: accentColor
                            font.pixelSize:13
                        }
                        Text{
                            text: "JSON"
                            color: textColor
                            font.pixelSize: 12
                        }
                        Item{
                            Layout.fillWidth: true
                        }
                        Text{
                            text: grow
                            color: mutedColor
                            font.pixelSize: 15
                        }
                        Text{
                            text: "O"
                            color: mutedColor
                            font.pixelSize: 17

                        }
                    }
                    TextArea{
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        readOnly: true
                        text: '{\n     "message": hello world, \n "success": true\n}'
                        color: selectedTextColor
                        font.family: "Consolas"
                        font.pixelSize: 11
                        wrapMode: TextEdit.NoWrap
                        background: null
                    }
                }
            }
        }
        //bottomstatusbar
        Rectangle{
            Layout.fillWidth: true
            Layout.preferredHeight:34
            color: "#0f1620"
            RowLayout{
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                Text{
                    text: "Status: 200"
                    color: mutedColor
                    font.pixelSize: 10
                }
                Item{
                    Layout.fillWidth: true
                }
                Text{
                    text: "Time: 42 ms"
                    color: mutedColor
                    font.pixelSize: 10
                }
            }
        }
    }
}