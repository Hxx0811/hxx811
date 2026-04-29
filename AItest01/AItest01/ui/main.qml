import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import CarSystem 1.0

ApplicationWindow {
    id: window
    visible: true
    width: 1280
    height: 720
    title: qsTr("\u667a\u80fd\u8f66\u8f7d\u7cfb\u7edf")
    color: "#08081a"

    property bool statusBlinkState: false

    VehicleManager {
        id: vehicleManager
        Component.onCompleted: startEngine()
    }

    Timer {
        interval: 480; running: true; repeat: true
        onTriggered: window.statusBlinkState = !window.statusBlinkState
    }

    // ── top status bar ──
    Rectangle {
        id: statusBar
        anchors.top: parent.top
        width: parent.width
        height: 44
        color: "#0e0e28"
        z: 100

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 24
            anchors.rightMargin: 24

            Rectangle {
                width: 38; height: 26; radius: 5
                color: vehicleManager.engineRunning ? "#00d4ff" : "#2a2a44"
                Text {
                    anchors.centerIn: parent
                    text: vehicleManager.gear
                    color: vehicleManager.engineRunning ? "#08081a" : "#666"
                    font { pixelSize: 14; bold: true; family: "Consolas" }
                }
            }

            Rectangle {
                width: 1; height: 20; color: "#1e1e3e"
                Layout.leftMargin: 12; Layout.rightMargin: 12
            }

            Text {
                text: vehicleManager.engineRunning
                      ? qsTr("\u5f15\u64ce\u8fd0\u884c\u4e2d") : qsTr("\u5f15\u64ce\u5df2\u5173\u95ed")
                color: vehicleManager.engineRunning ? "#33cc66" : "#886644"
                font.pixelSize: 12
            }

            Rectangle { width: 1; height: 20; color: "#1e1e3e"; Layout.leftMargin: 14; Layout.rightMargin: 14 }

            // Left turn signal blinker
            Text {
                text: "\u25c4\u25c4"
                color: vehicleManager.leftTurnSignal && window.statusBlinkState ? "#99dd00" : "#1e2e0e"
                font { pixelSize: 14; bold: true }
                Behavior on color { ColorAnimation { duration: 80 } }
            }

            // Speed display in center-left
            Text {
                text: vehicleManager.speed + " km/h"
                color: "#334455"
                font { pixelSize: 12; family: "Consolas" }
                Layout.leftMargin: 10
            }

            // Right turn signal blinker
            Text {
                text: "\u25ba\u25ba"
                color: vehicleManager.rightTurnSignal && window.statusBlinkState ? "#99dd00" : "#1e2e0e"
                font { pixelSize: 14; bold: true }
                Layout.leftMargin: 10
                Behavior on color { ColorAnimation { duration: 80 } }
            }

            Item { Layout.fillWidth: true }

            Text {
                id: clockText
                text: Qt.formatTime(new Date(), "HH:mm")
                color: "#ffffff"
                font { pixelSize: 20; family: "Consolas"; bold: true }
            }

            Timer {
                interval: 1000; running: true; repeat: true
                onTriggered: clockText.text = Qt.formatTime(new Date(), "HH:mm")
            }

            Item { Layout.fillWidth: true }

            Row {
                spacing: 18

                Text {
                    text: vehicleManager.engineTemp + "\u00b0C"
                    color: vehicleManager.engineTemp > 100 ? "#ff4444" : "#5577aa"
                    font.pixelSize: 13
                }

                Rectangle { width: 1; height: 16; color: "#1e1e3e"; anchors.verticalCenter: parent.verticalCenter }

                Text {
                    text: vehicleManager.fuelLevel + "%"
                    color: vehicleManager.fuelLevel < 20 ? "#ff4444" : "#5577aa"
                    font.pixelSize: 13
                }

                Rectangle { width: 1; height: 16; color: "#1e1e3e"; anchors.verticalCenter: parent.verticalCenter }

                Text {
                    text: vehicleManager.totalMileage.toFixed(1) + " km"
                    color: "#5577aa"
                    font.pixelSize: 13
                }
            }
        }
    }

    // ── main content area ──
    StackLayout {
        id: contentArea
        anchors.top: statusBar.bottom
        anchors.bottom: navBar.top
        anchors.left: parent.left
        anchors.right: parent.right
        currentIndex: navBar.currentIndex

        Dashboard { vehicleManager: vehicleManager }
        Navigation {}
        MediaPlayer {}
        Settings { vehicleManager: vehicleManager }
    }

    // ── bottom navigation bar ──
    Rectangle {
        id: navBar
        anchors.bottom: parent.bottom
        width: parent.width
        height: 60
        color: "#0e0e28"
        z: 100

        property int currentIndex: 0

        Row {
            anchors.centerIn: parent
            spacing: 0

            Repeater {
                model: ListModel {
                    ListElement { label: "\u4eea\u8868\u76d8"; icon: "\u25ce" }
                    ListElement { label: "\u5bfc\u822a";   icon: "\u25c8" }
                    ListElement { label: "\u5a92\u4f53";   icon: "\u266b" }
                    ListElement { label: "\u8bbe\u7f6e";   icon: "\u2699" }
                }

                delegate: Item {
                    width: window.width / 4
                    height: 60

                    Rectangle {
                        anchors.fill: parent
                        color: navBar.currentIndex === index ? "#141438" : "transparent"

                        Rectangle {
                            anchors.top: parent.top; width: parent.width; height: 2
                            color: navBar.currentIndex === index ? "#00d4ff" : "transparent"
                        }

                        Column {
                            anchors.centerIn: parent
                            spacing: 3

                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: model.icon
                                color: navBar.currentIndex === index ? "#00d4ff" : "#3a4a5a"
                                font.pixelSize: 20
                            }
                            Text {
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: model.label
                                color: navBar.currentIndex === index ? "#00d4ff" : "#3a4a5a"
                                font.pixelSize: 12
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: navBar.currentIndex = index
                        }
                    }
                }
            }
        }
    }
}
