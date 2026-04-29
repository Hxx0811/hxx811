import QtQuick 2.15
import QtQuick.Layouts 1.15
import "components"

Item {
    id: root
    property QtObject vehicleManager

    // Simulated tire pressures (PSI), initialized to normal range
    property real tirePressureFL: 33.5
    property real tirePressureFR: 33.2
    property real tirePressureRL: 33.8
    property real tirePressureRR: 33.4

    // Blink state for turn signals
    property bool blinkState: false

    Rectangle {
        anchors.fill: parent
        color: "#08081a"
    }

    // Timer: slowly fluctuate tire pressure
    Timer {
        interval: 2500; running: true; repeat: true
        onTriggered: {
            var base = 33.2
            root.tirePressureFL = parseFloat((base + (Math.random() * 2.4 - 1.2)).toFixed(1))
            root.tirePressureFR = parseFloat((base + (Math.random() * 2.4 - 1.2)).toFixed(1))
            root.tirePressureRL = parseFloat((base + (Math.random() * 2.4 - 1.2)).toFixed(1))
            root.tirePressureRR = parseFloat((base + (Math.random() * 2.4 - 1.2)).toFixed(1))
        }
    }

    // Timer: blink turn signals at ~1.5 Hz
    Timer {
        interval: 480; running: true; repeat: true
        onTriggered: root.blinkState = !root.blinkState
    }

    Item {
        anchors.fill: parent
        anchors.margins: 16

        // ── central speed gauge ──
        CircularGauge {
            id: speedGauge
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 6
            width: Math.min(parent.width * 0.36, parent.height * 0.58)
            height: width
            value: vehicleManager ? vehicleManager.speed : 0
            maxValue: 220
            unit: "km/h"
            label: "\u901f\u5ea6"
            accentColor: "#00d4ff"
        }

        // ── left RPM gauge ──
        CircularGauge {
            id: rpmGauge
            anchors.right: speedGauge.left
            anchors.rightMargin: 14
            anchors.verticalCenter: speedGauge.verticalCenter
            anchors.verticalCenterOffset: 18
            width: speedGauge.width * 0.56
            height: width
            value: vehicleManager ? vehicleManager.rpm : 0
            maxValue: 6000
            unit: "RPM"
            label: "\u8f6c\u901f"
            accentColor: "#ff8800"
            warningThreshold: 4000
            dangerThreshold: 4800
        }

        // ── right info panel ──
        Column {
            id: infoPanel
            anchors.left: speedGauge.right
            anchors.leftMargin: 20
            anchors.verticalCenter: speedGauge.verticalCenter
            anchors.verticalCenterOffset: 8
            spacing: 10
            width: 158

            // gear display
            Rectangle {
                width: parent.width; height: 68
                radius: 12; color: "#0e0e28"
                border.color: "#1a1a3e"; border.width: 1

                Column {
                    anchors.centerIn: parent; spacing: 2
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: qsTr("\u6321\u4f4d")
                        color: "#5577aa"; font.pixelSize: 11
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: vehicleManager ? vehicleManager.gear : "P"
                        color: "#00d4ff"
                        font { pixelSize: 32; bold: true; family: "Consolas" }
                    }
                }
            }

            // mileage display
            Rectangle {
                width: parent.width; height: 68
                radius: 12; color: "#0e0e28"
                border.color: "#1a1a3e"; border.width: 1

                Column {
                    anchors.centerIn: parent; spacing: 4
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: qsTr("\u603b\u91cc\u7a0b")
                        color: "#5577aa"; font.pixelSize: 11
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: vehicleManager ? vehicleManager.totalMileage.toFixed(1) : "0"
                        color: "#ffffff"
                        font { pixelSize: 18; bold: true; family: "Consolas" }
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "km"; color: "#5577aa"; font.pixelSize: 10
                    }
                }
            }

            // engine status
            Rectangle {
                width: parent.width; height: 40
                radius: 12
                color: vehicleManager && vehicleManager.engineRunning ? "#0a2218" : "#22100a"
                border.color: vehicleManager && vehicleManager.engineRunning ? "#1a4a30" : "#4a2a1a"
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: vehicleManager && vehicleManager.engineRunning
                          ? qsTr("\u5f15\u64ce\u6b63\u5e38") : qsTr("\u5f15\u64ce\u5173\u95ed")
                    color: vehicleManager && vehicleManager.engineRunning ? "#33cc66" : "#cc6633"
                    font { pixelSize: 13; bold: true }
                }
            }

            // headlights indicator
            Rectangle {
                width: parent.width; height: 36
                radius: 10
                color: vehicleManager && vehicleManager.headlightsOn ? "#0a1822" : "#0e0e28"
                border.color: vehicleManager && vehicleManager.headlightsOn ? "#1a4a70" : "#1a1a3e"
                border.width: 1

                Row {
                    anchors.centerIn: parent; spacing: 6
                    Text {
                        text: "\u25ce"
                        color: vehicleManager && vehicleManager.headlightsOn ? "#ffdd88" : "#2a2a44"
                        font.pixelSize: 15
                    }
                    Text {
                        text: qsTr("\u5927\u706f")
                        color: vehicleManager && vehicleManager.headlightsOn ? "#ffdd88" : "#445566"
                        font { pixelSize: 12; bold: true }
                    }
                    Text {
                        text: vehicleManager && vehicleManager.headlightsOn ? "ON" : "OFF"
                        color: vehicleManager && vehicleManager.headlightsOn ? "#ffdd88" : "#33334a"
                        font { pixelSize: 11; family: "Consolas" }
                    }
                }
            }
        }

        // ── indicator lights strip (below gauges) ──
        Row {
            id: indicatorStrip
            anchors.top: speedGauge.bottom
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 10
            height: 46

            // Left turn signal
            Rectangle {
                width: 82; height: 38; radius: 8
                color: vehicleManager && vehicleManager.leftTurnSignal && blinkState ? "#162400" : "#0c0c1e"
                border.color: vehicleManager && vehicleManager.leftTurnSignal && blinkState ? "#77bb00" : "#1a1a3e"
                border.width: 1

                Behavior on color { ColorAnimation { duration: 80 } }

                Row {
                    anchors.centerIn: parent; spacing: 4
                    Text {
                        text: "\u25c4"
                        color: vehicleManager && vehicleManager.leftTurnSignal && blinkState ? "#99dd00" : "#2a3a1a"
                        font { pixelSize: 15; bold: true }
                        Behavior on color { ColorAnimation { duration: 80 } }
                    }
                    Text {
                        text: qsTr("\u5de6\u8f6c")
                        color: vehicleManager && vehicleManager.leftTurnSignal && blinkState ? "#99dd00" : "#334433"
                        font { pixelSize: 11 }
                        Behavior on color { ColorAnimation { duration: 80 } }
                    }
                }
            }

            // Right turn signal
            Rectangle {
                width: 82; height: 38; radius: 8
                color: vehicleManager && vehicleManager.rightTurnSignal && blinkState ? "#162400" : "#0c0c1e"
                border.color: vehicleManager && vehicleManager.rightTurnSignal && blinkState ? "#77bb00" : "#1a1a3e"
                border.width: 1

                Behavior on color { ColorAnimation { duration: 80 } }

                Row {
                    anchors.centerIn: parent; spacing: 4
                    Text {
                        text: qsTr("\u53f3\u8f6c")
                        color: vehicleManager && vehicleManager.rightTurnSignal && blinkState ? "#99dd00" : "#334433"
                        font { pixelSize: 11 }
                        Behavior on color { ColorAnimation { duration: 80 } }
                    }
                    Text {
                        text: "\u25ba"
                        color: vehicleManager && vehicleManager.rightTurnSignal && blinkState ? "#99dd00" : "#2a3a1a"
                        font { pixelSize: 15; bold: true }
                        Behavior on color { ColorAnimation { duration: 80 } }
                    }
                }
            }

            Rectangle { width: 1; height: 28; color: "#1e1e3e"; anchors.verticalCenter: parent.verticalCenter }

            // Driving mode (derived from speed)
            Rectangle {
                width: 112; height: 38; radius: 8
                color: vehicleManager && vehicleManager.speed > 100 ? "#180800"
                     : vehicleManager && vehicleManager.speed > 40  ? "#001220"
                     : "#001408"
                border.color: vehicleManager && vehicleManager.speed > 100 ? "#aa4400"
                            : vehicleManager && vehicleManager.speed > 40  ? "#004488"
                            : "#004422"
                border.width: 1

                Row {
                    anchors.centerIn: parent; spacing: 5
                    Text {
                        text: vehicleManager && vehicleManager.speed > 100 ? "\u26a1"
                            : vehicleManager && vehicleManager.speed > 40  ? "\u2713"
                            : "\u2665"
                        color: vehicleManager && vehicleManager.speed > 100 ? "#ff8800"
                             : vehicleManager && vehicleManager.speed > 40  ? "#00d4ff"
                             : "#33cc66"
                        font.pixelSize: 14
                    }
                    Text {
                        text: vehicleManager && vehicleManager.speed > 100 ? qsTr("\u8fd0\u52a8\u6a21\u5f0f")
                            : vehicleManager && vehicleManager.speed > 40  ? qsTr("\u8212\u9002\u6a21\u5f0f")
                            : qsTr("\u7ecf\u6d4e\u6a21\u5f0f")
                        color: vehicleManager && vehicleManager.speed > 100 ? "#ff8800"
                             : vehicleManager && vehicleManager.speed > 40  ? "#00d4ff"
                             : "#33cc66"
                        font { pixelSize: 12; bold: true }
                    }
                }
            }

            Rectangle { width: 1; height: 28; color: "#1e1e3e"; anchors.verticalCenter: parent.verticalCenter }

            // ESP stability control
            Rectangle {
                width: 72; height: 38; radius: 8
                color: "#0c0c1e"
                border.color: "#1e3a1e"; border.width: 1

                Row {
                    anchors.centerIn: parent; spacing: 5
                    Rectangle { width: 7; height: 7; radius: 3.5; color: "#33cc66"; anchors.verticalCenter: parent.verticalCenter }
                    Text {
                        text: "ESP"
                        color: "#33cc66"
                        font { pixelSize: 13; bold: true; family: "Consolas" }
                    }
                }
            }

            // ABS
            Rectangle {
                width: 72; height: 38; radius: 8
                color: "#0c0c1e"
                border.color: "#1e3a1e"; border.width: 1

                Row {
                    anchors.centerIn: parent; spacing: 5
                    Rectangle { width: 7; height: 7; radius: 3.5; color: "#33cc66"; anchors.verticalCenter: parent.verticalCenter }
                    Text {
                        text: "ABS"
                        color: "#33cc66"
                        font { pixelSize: 13; bold: true; family: "Consolas" }
                    }
                }
            }

            // Seat belt reminder
            Rectangle {
                width: 72; height: 38; radius: 8
                color: "#0c0c1e"
                border.color: "#1e3a1e"; border.width: 1

                Column {
                    anchors.centerIn: parent; spacing: 1
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "\u2468"
                        color: "#33cc66"; font.pixelSize: 14
                    }
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: qsTr("\u5b89\u5168\u5e26")
                        color: "#33cc66"; font.pixelSize: 9
                    }
                }
            }

            Rectangle { width: 1; height: 28; color: "#1e1e3e"; anchors.verticalCenter: parent.verticalCenter }

            // Instantaneous fuel consumption indicator
            Rectangle {
                width: 100; height: 38; radius: 8
                color: "#0c0c1e"
                border.color: "#1a1a3e"; border.width: 1

                Column {
                    anchors.centerIn: parent; spacing: 0
                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: qsTr("\u5373\u65f6\u6cb9\u8017")
                        color: "#5577aa"; font.pixelSize: 9
                    }
                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter; spacing: 2
                        Text {
                            text: vehicleManager ? (vehicleManager.speed > 0
                                  ? (4.5 + vehicleManager.speed * 0.05 + (vehicleManager.rpm - 1000) * 0.0008).toFixed(1)
                                  : "0.0") : "0.0"
                            color: "#ffffff"
                            font { pixelSize: 14; bold: true; family: "Consolas" }
                        }
                        Text {
                            text: "L/h"
                            color: "#5577aa"; font.pixelSize: 10
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                }
            }
        }

        // ── bottom status section ──
        Column {
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 4
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 8

            // Fuel and temperature bars row
            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 48

                // fuel level bar
                Item {
                    width: 260; height: 40
                    Text {
                        anchors.left: parent.left; anchors.top: parent.top
                        text: qsTr("\u6cb9\u91cf")
                        color: "#5577aa"; font.pixelSize: 12
                    }
                    Text {
                        anchors.right: parent.right; anchors.top: parent.top
                        text: (vehicleManager ? vehicleManager.fuelLevel : 0) + "%"
                        color: "#ffffff"
                        font { pixelSize: 14; bold: true; family: "Consolas" }
                    }
                    Rectangle {
                        anchors.bottom: parent.bottom; width: parent.width; height: 10
                        radius: 5; color: "#141430"
                        Rectangle {
                            width: parent.width * Math.max(0, Math.min(1, (vehicleManager ? vehicleManager.fuelLevel : 0) / 100))
                            height: parent.height; radius: 5
                            color: (vehicleManager && vehicleManager.fuelLevel < 15) ? "#ff3333"
                                 : (vehicleManager && vehicleManager.fuelLevel < 30) ? "#ff8800"
                                 : "#00d4ff"
                            Behavior on width { NumberAnimation { duration: 300 } }
                            Behavior on color { ColorAnimation { duration: 500 } }
                        }
                    }
                }

                // engine temperature bar
                Item {
                    width: 260; height: 40
                    Text {
                        anchors.left: parent.left; anchors.top: parent.top
                        text: qsTr("\u6c34\u6e29")
                        color: "#5577aa"; font.pixelSize: 12
                    }
                    Text {
                        anchors.right: parent.right; anchors.top: parent.top
                        text: (vehicleManager ? vehicleManager.engineTemp : 0) + "\u00b0C"
                        color: "#ffffff"
                        font { pixelSize: 14; bold: true; family: "Consolas" }
                    }
                    Rectangle {
                        anchors.bottom: parent.bottom; width: parent.width; height: 10
                        radius: 5; color: "#141430"
                        Rectangle {
                            width: parent.width * Math.max(0, Math.min(1, (vehicleManager ? vehicleManager.engineTemp : 0) / 120))
                            height: parent.height; radius: 5
                            color: (vehicleManager && vehicleManager.engineTemp > 105) ? "#ff3333"
                                 : (vehicleManager && vehicleManager.engineTemp > 95)  ? "#ff8800"
                                 : "#00d4ff"
                            Behavior on width { NumberAnimation { duration: 300 } }
                            Behavior on color { ColorAnimation { duration: 500 } }
                        }
                    }
                }
            }

            // Tire pressure panel
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                width: 580; height: 62
                radius: 10
                color: "#0a0a1e"
                border.color: "#1a1a3e"; border.width: 1

                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 14
                    spacing: 0

                    Column {
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 2
                        Text {
                            text: "\u25a0"
                            color: "#5577aa"; font.pixelSize: 8
                        }
                        Text {
                            text: qsTr("\u80ce\u538b")
                            color: "#5577aa"; font.pixelSize: 10
                        }
                        Text {
                            text: "TPMS"
                            color: "#334455"; font { pixelSize: 8; family: "Consolas" }
                        }
                    }

                    // Car outline with 4 tire positions
                    Item {
                        width: 500; height: 58
                        anchors.verticalCenter: parent.verticalCenter

                        Row {
                            anchors.centerIn: parent
                            spacing: 0

                            // Front Left tire
                            Column {
                                spacing: 3; width: 110
                                anchors.verticalCenter: parent.verticalCenter
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("\u5de6\u524d")
                                    color: "#445566"; font.pixelSize: 10
                                }
                                Row {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    spacing: 4
                                    Rectangle {
                                        width: 8; height: 8; radius: 4
                                        anchors.verticalCenter: parent.verticalCenter
                                        color: tirePressureFL < 28 ? "#ff3333" : tirePressureFL < 31 ? "#ff8800" : "#33cc66"
                                        Behavior on color { ColorAnimation { duration: 400 } }
                                    }
                                    Text {
                                        text: tirePressureFL.toFixed(1) + " psi"
                                        color: tirePressureFL < 28 ? "#ff5555" : tirePressureFL < 31 ? "#ffaa44" : "#aabbcc"
                                        font { pixelSize: 13; family: "Consolas"; bold: true }
                                    }
                                }
                            }

                            Rectangle { width: 1; height: 44; color: "#1a1a3e"; anchors.verticalCenter: parent.verticalCenter }

                            // Front Right tire
                            Column {
                                spacing: 3; width: 110
                                anchors.verticalCenter: parent.verticalCenter
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("\u53f3\u524d")
                                    color: "#445566"; font.pixelSize: 10
                                }
                                Row {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    spacing: 4
                                    Rectangle {
                                        width: 8; height: 8; radius: 4
                                        anchors.verticalCenter: parent.verticalCenter
                                        color: tirePressureFR < 28 ? "#ff3333" : tirePressureFR < 31 ? "#ff8800" : "#33cc66"
                                        Behavior on color { ColorAnimation { duration: 400 } }
                                    }
                                    Text {
                                        text: tirePressureFR.toFixed(1) + " psi"
                                        color: tirePressureFR < 28 ? "#ff5555" : tirePressureFR < 31 ? "#ffaa44" : "#aabbcc"
                                        font { pixelSize: 13; family: "Consolas"; bold: true }
                                    }
                                }
                            }

                            Rectangle { width: 1; height: 44; color: "#1a1a3e"; anchors.verticalCenter: parent.verticalCenter }

                            // Rear Left tire
                            Column {
                                spacing: 3; width: 110
                                anchors.verticalCenter: parent.verticalCenter
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("\u5de6\u540e")
                                    color: "#445566"; font.pixelSize: 10
                                }
                                Row {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    spacing: 4
                                    Rectangle {
                                        width: 8; height: 8; radius: 4
                                        anchors.verticalCenter: parent.verticalCenter
                                        color: tirePressureRL < 28 ? "#ff3333" : tirePressureRL < 31 ? "#ff8800" : "#33cc66"
                                        Behavior on color { ColorAnimation { duration: 400 } }
                                    }
                                    Text {
                                        text: tirePressureRL.toFixed(1) + " psi"
                                        color: tirePressureRL < 28 ? "#ff5555" : tirePressureRL < 31 ? "#ffaa44" : "#aabbcc"
                                        font { pixelSize: 13; family: "Consolas"; bold: true }
                                    }
                                }
                            }

                            Rectangle { width: 1; height: 44; color: "#1a1a3e"; anchors.verticalCenter: parent.verticalCenter }

                            // Rear Right tire
                            Column {
                                spacing: 3; width: 110
                                anchors.verticalCenter: parent.verticalCenter
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("\u53f3\u540e")
                                    color: "#445566"; font.pixelSize: 10
                                }
                                Row {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    spacing: 4
                                    Rectangle {
                                        width: 8; height: 8; radius: 4
                                        anchors.verticalCenter: parent.verticalCenter
                                        color: tirePressureRR < 28 ? "#ff3333" : tirePressureRR < 31 ? "#ff8800" : "#33cc66"
                                        Behavior on color { ColorAnimation { duration: 400 } }
                                    }
                                    Text {
                                        text: tirePressureRR.toFixed(1) + " psi"
                                        color: tirePressureRR < 28 ? "#ff5555" : tirePressureRR < 31 ? "#ffaa44" : "#aabbcc"
                                        font { pixelSize: 13; family: "Consolas"; bold: true }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
