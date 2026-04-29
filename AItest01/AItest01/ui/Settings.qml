import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root
    property QtObject vehicleManager

    Rectangle { anchors.fill: parent; color: "#08081a" }

    Flickable {
        anchors.fill: parent
        anchors.margins: 24
        contentHeight: settingsColumn.height
        clip: true

        ColumnLayout {
            id: settingsColumn
            width: parent.width
            spacing: 20

            // ── Vehicle Control ──
            SettingsSection {
                title: qsTr("\u8f66\u8f86\u63a7\u5236")

                ColumnLayout {
                    width: parent.width
                    spacing: 12

                    // engine start/stop
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u5f15\u64ce"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Rectangle {
                            width: 100; height: 36; radius: 18
                            color: vehicleManager && vehicleManager.engineRunning ? "#1a3a2a" : "#3a1a1a"
                            border.color: vehicleManager && vehicleManager.engineRunning ? "#33cc66" : "#cc3333"
                            border.width: 1
                            Text {
                                anchors.centerIn: parent
                                text: vehicleManager && vehicleManager.engineRunning
                                      ? qsTr("\u5173\u95ed\u5f15\u64ce") : qsTr("\u542f\u52a8\u5f15\u64ce")
                                color: vehicleManager && vehicleManager.engineRunning ? "#33cc66" : "#cc3333"
                                font { pixelSize: 12; bold: true }
                            }
                            MouseArea {
                                anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    if (vehicleManager.engineRunning) vehicleManager.stopEngine();
                                    else vehicleManager.startEngine();
                                }
                            }
                        }
                    }

                    // gear selection
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u6321\u4f4d\u9009\u62e9"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Row {
                            spacing: 6
                            Repeater {
                                model: ["P", "R", "N", "D"]
                                Rectangle {
                                    width: 44; height: 36; radius: 8
                                    color: vehicleManager && vehicleManager.gear === modelData ? "#00d4ff" : "#0e0e28"
                                    border.color: vehicleManager && vehicleManager.gear === modelData ? "#00d4ff" : "#1a1a3e"
                                    border.width: 1
                                    Text {
                                        anchors.centerIn: parent; text: modelData
                                        color: vehicleManager && vehicleManager.gear === modelData ? "#08081a" : "#cccccc"
                                        font { pixelSize: 15; bold: true; family: "Consolas" }
                                    }
                                    MouseArea {
                                        anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                        onClicked: if (vehicleManager) vehicleManager.setGear(modelData)
                                    }
                                }
                            }
                        }
                    }

                    // headlights
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u5927\u706f"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Switch {
                            checked: vehicleManager ? vehicleManager.headlightsOn : false
                            onToggled: if (vehicleManager) vehicleManager.headlightsOn = checked
                            indicator: Rectangle {
                                implicitWidth: 50; implicitHeight: 26; radius: 13
                                color: parent.checked ? "#00d4ff" : "#1a1a3e"
                                Rectangle {
                                    x: parent.parent.checked ? parent.width - width - 3 : 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: 20; height: 20; radius: 10
                                    color: "#ffffff"
                                    Behavior on x { NumberAnimation { duration: 150 } }
                                }
                            }
                        }
                    }

                    // turn signals
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u8f6c\u5411\u706f"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Row {
                            spacing: 8
                            Rectangle {
                                width: 60; height: 36; radius: 8
                                color: vehicleManager && vehicleManager.leftTurnSignal ? "#ff8800" : "#0e0e28"
                                border.color: "#1a1a3e"
                                Text {
                                    anchors.centerIn: parent; text: "\u25c0 \u5de6"
                                    color: vehicleManager && vehicleManager.leftTurnSignal ? "#08081a" : "#cccccc"
                                    font { pixelSize: 12; bold: true }
                                }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: if (vehicleManager) vehicleManager.leftTurnSignal = !vehicleManager.leftTurnSignal
                                }
                            }
                            Rectangle {
                                width: 60; height: 36; radius: 8
                                color: vehicleManager && vehicleManager.rightTurnSignal ? "#ff8800" : "#0e0e28"
                                border.color: "#1a1a3e"
                                Text {
                                    anchors.centerIn: parent; text: "\u53f3 \u25b6"
                                    color: vehicleManager && vehicleManager.rightTurnSignal ? "#08081a" : "#cccccc"
                                    font { pixelSize: 12; bold: true }
                                }
                                MouseArea {
                                    anchors.fill: parent; cursorShape: Qt.PointingHandCursor
                                    onClicked: if (vehicleManager) vehicleManager.rightTurnSignal = !vehicleManager.rightTurnSignal
                                }
                            }
                        }
                    }
                }
            }

            // ── Display Settings ──
            SettingsSection {
                title: qsTr("\u663e\u793a\u8bbe\u7f6e")

                ColumnLayout {
                    width: parent.width
                    spacing: 16

                    // brightness
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u5c4f\u5e55\u4eae\u5ea6"); color: "#cccccc"; font.pixelSize: 14 }
                        Item { Layout.fillWidth: true }
                        Slider {
                            id: brightnessSlider
                            Layout.preferredWidth: 240
                            from: 10; to: 100; value: 80
                            background: Rectangle {
                                x: brightnessSlider.leftPadding
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                width: brightnessSlider.availableWidth; height: 4; radius: 2; color: "#141430"
                                Rectangle {
                                    width: brightnessSlider.visualPosition * parent.width
                                    height: parent.height; radius: 2; color: "#00d4ff"
                                }
                            }
                            handle: Rectangle {
                                x: brightnessSlider.leftPadding + brightnessSlider.visualPosition * (brightnessSlider.availableWidth - width)
                                y: brightnessSlider.topPadding + brightnessSlider.availableHeight / 2 - height / 2
                                width: 18; height: 18; radius: 9; color: "#00d4ff"
                                border.color: "#ffffff"; border.width: 2
                            }
                        }
                        Text {
                            text: Math.round(brightnessSlider.value) + "%"
                            color: "#ffffff"; font { pixelSize: 13; family: "Consolas" }
                            Layout.preferredWidth: 42
                        }
                    }

                    // theme mode
                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u591c\u95f4\u6a21\u5f0f"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Switch {
                            checked: true
                            indicator: Rectangle {
                                implicitWidth: 50; implicitHeight: 26; radius: 13
                                color: parent.checked ? "#00d4ff" : "#1a1a3e"
                                Rectangle {
                                    x: parent.parent.checked ? parent.width - width - 3 : 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: 20; height: 20; radius: 10; color: "#ffffff"
                                    Behavior on x { NumberAnimation { duration: 150 } }
                                }
                            }
                        }
                    }
                }
            }

            // ── Sound Settings ──
            SettingsSection {
                title: qsTr("\u58f0\u97f3\u8bbe\u7f6e")

                ColumnLayout {
                    width: parent.width
                    spacing: 16

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u7cfb\u7edf\u97f3\u91cf"); color: "#cccccc"; font.pixelSize: 14 }
                        Item { Layout.fillWidth: true }
                        Slider {
                            id: volumeSlider
                            Layout.preferredWidth: 240
                            from: 0; to: 100; value: 50
                            background: Rectangle {
                                x: volumeSlider.leftPadding
                                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                                width: volumeSlider.availableWidth; height: 4; radius: 2; color: "#141430"
                                Rectangle {
                                    width: volumeSlider.visualPosition * parent.width
                                    height: parent.height; radius: 2; color: "#00d4ff"
                                }
                            }
                            handle: Rectangle {
                                x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
                                y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                                width: 18; height: 18; radius: 9; color: "#00d4ff"
                                border.color: "#ffffff"; border.width: 2
                            }
                        }
                        Text {
                            text: Math.round(volumeSlider.value) + "%"
                            color: "#ffffff"; font { pixelSize: 13; family: "Consolas" }
                            Layout.preferredWidth: 42
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Text { text: qsTr("\u5bfc\u822a\u63d0\u793a\u97f3"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }
                        Switch {
                            checked: true
                            indicator: Rectangle {
                                implicitWidth: 50; implicitHeight: 26; radius: 13
                                color: parent.checked ? "#00d4ff" : "#1a1a3e"
                                Rectangle {
                                    x: parent.parent.checked ? parent.width - width - 3 : 3
                                    anchors.verticalCenter: parent.verticalCenter
                                    width: 20; height: 20; radius: 10; color: "#ffffff"
                                    Behavior on x { NumberAnimation { duration: 150 } }
                                }
                            }
                        }
                    }
                }
            }

            // ── Language Settings ──
            SettingsSection {
                title: qsTr("\u8bed\u8a00\u8bbe\u7f6e")

                RowLayout {
                    width: parent.width

                    Text { text: qsTr("\u7cfb\u7edf\u8bed\u8a00"); color: "#cccccc"; font.pixelSize: 14; Layout.fillWidth: true }

                    ComboBox {
                        id: langCombo
                        Layout.preferredWidth: 180
                        model: ["\u7b80\u4f53\u4e2d\u6587", "English", "\u65e5\u672c\u8a9e"]
                        currentIndex: 0

                        contentItem: Text {
                            leftPadding: 14
                            text: langCombo.displayText
                            color: "#ffffff"
                            font.pixelSize: 14
                            verticalAlignment: Text.AlignVCenter
                        }

                        background: Rectangle {
                            implicitHeight: 40; radius: 10
                            color: "#0e0e28"; border.color: "#1a1a3e"; border.width: 1
                        }

                        popup: Popup {
                            y: langCombo.height + 4
                            width: langCombo.width; padding: 4

                            contentItem: ListView {
                                implicitHeight: contentHeight
                                model: langCombo.delegateModel
                                clip: true
                            }

                            background: Rectangle { radius: 10; color: "#0e0e28"; border.color: "#1a1a3e" }
                        }

                        delegate: ItemDelegate {
                            width: langCombo.width
                            contentItem: Text {
                                text: modelData; color: "#cccccc"; font.pixelSize: 14
                            }
                            background: Rectangle {
                                color: highlighted ? "#141438" : "transparent"
                            }
                            highlighted: langCombo.highlightedIndex === index
                        }
                    }
                }
            }

            // ── About ──
            SettingsSection {
                title: qsTr("\u5173\u4e8e")

                ColumnLayout {
                    width: parent.width
                    spacing: 8

                    RowLayout {
                        Text { text: qsTr("\u7cfb\u7edf\u7248\u672c"); color: "#5577aa"; font.pixelSize: 13; Layout.preferredWidth: 100 }
                        Text { text: "v1.0.0"; color: "#cccccc"; font.pixelSize: 13 }
                    }
                    RowLayout {
                        Text { text: qsTr("\u8f66\u8f86\u578b\u53f7"); color: "#5577aa"; font.pixelSize: 13; Layout.preferredWidth: 100 }
                        Text { text: qsTr("\u667a\u80fd\u7535\u52a8SUV"); color: "#cccccc"; font.pixelSize: 13 }
                    }
                    RowLayout {
                        Text { text: "VIN"; color: "#5577aa"; font.pixelSize: 13; Layout.preferredWidth: 100 }
                        Text { text: "LSVAU2180N2123456"; color: "#cccccc"; font { pixelSize: 13; family: "Consolas" } }
                    }
                    RowLayout {
                        Text { text: "Qt"; color: "#5577aa"; font.pixelSize: 13; Layout.preferredWidth: 100 }
                        Text { text: "6.x"; color: "#cccccc"; font.pixelSize: 13 }
                    }
                }
            }

            Item { Layout.preferredHeight: 20 }
        }
    }

    // ── reusable section component ──
    component SettingsSection: ColumnLayout {
        property string title: ""
        Layout.fillWidth: true
        spacing: 12

        Text {
            text: title
            color: "#00d4ff"
            font { pixelSize: 16; bold: true }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: sectionContent.implicitHeight + 32
            radius: 14
            color: "#0c0c24"
            border.color: "#1a1a3e"; border.width: 1

            ColumnLayout {
                id: sectionContent
                anchors.fill: parent
                anchors.margins: 16

                Repeater {
                    model: parent.parent.children.length - 2
                    Item {}
                }
            }
        }

        default property alias content: sectionContent.data
    }
}
