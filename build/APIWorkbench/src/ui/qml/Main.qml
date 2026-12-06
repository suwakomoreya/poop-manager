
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
                }
            }
        }
    }
}