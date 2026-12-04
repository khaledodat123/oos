import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    visibility: Window.Maximized

    width: 1280
    height: 800

    title: "OOS - Open Operating System"

    color: "#10141F"

    property bool listening: false

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 28

        Text {
            text: "OOS"
            color: "#FFFFFF"
            font.pixelSize: 64
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "Your operating system. Your voice."
            color: "#929CB2"
            font.pixelSize: 19
            Layout.alignment: Qt.AlignHCenter
        }

        Rectangle {
            width: 120
            height: 120
            radius: 60

            color: listening ? "#235D83" : "#202E46"

            Layout.alignment: Qt.AlignHCenter

            Text {
                anchors.centerIn: parent
                text: listening ? "●" : "🎙"
                font.pixelSize: 44
                color: "white"
            }

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    listening = !listening
                }
            }
        }

        Text {
            text: listening
                ? "Listening..."
                : "Tap to speak to OOS"

            color: "#FFFFFF"
            font.pixelSize: 17

            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "Offline AI Assistant | Arabic & English"
            color: "#75839C"
            font.pixelSize: 13

            Layout.alignment: Qt.AlignHCenter
        }
    }
}
