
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
        }
    }
}