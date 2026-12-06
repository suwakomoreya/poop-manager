import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow{
    visible: true
    width: 850
    height: 650
    title: "workbench"

    color: "#171717"
    
    ColumnLayout{
        // anchors.centerIn: parent
        Layout.preferredHeight: 100
        
        id:col
        /*
        anchors.fill: parent
        anchors.margins: 40
        */spacing: 30
        
        // higlight
        Rectangle{
            anchors.fill: parent
            color: '#332aaf'
            opacity:.12
            z: -1
        }
        
        Label{
            text: "qt quic"
            color: "white"
            font.pixelSize: 28
            
        }

        ComboBox{
            model: [qsTr("get"), qsTr("post")]
            Layout.preferredWidth: 200
            Layout.preferredHeight: 150
            font.pixelSize: 23
            Layout.alignment: Qt.AlignLeft
        }

        Button{
            
            Layout.preferredWidth: 400
            Layout.preferredHeight: 300
            text: "request"
            palette.buttonText: "black"
            onClicked: {
                console.log("button click")
            }
        }
    }
    ColumnLayout{
        width:20
        height: 200
        
        Rectangle{
            anchors.fill: parent
            color: "#2aaf31"
            opacity: .12
            z: -1
        }
    }
}