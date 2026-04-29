import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    Rectangle {
        anchors.fill: parent
        color: "#08081a"
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        // ── search bar ──
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 48
            radius: 24
            color: "#0e0e28"
            border.color: searchField.activeFocus ? "#00d4ff" : "#1a1a3e"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                anchors.rightMargin: 12
                spacing: 10

                Text {
                    text: "\u25c8"
                    color: "#5577aa"
                    font.pixelSize: 18
                }

                TextField {
                    id: searchField
                    Layout.fillWidth: true
                    placeholderText: qsTr("\u8f93\u5165\u76ee\u7684\u5730...")
                    placeholderTextColor: "#3a4a5a"
                    color: "#ffffff"
                    font.pixelSize: 14
                    background: Item {}
                }

                Rectangle {
                    width: 70; height: 32; radius: 16
                    color: "#00d4ff"

                    Text {
                        anchors.centerIn: parent
                        text: qsTr("\u641c\u7d22")
                        color: "#08081a"
                        font { pixelSize: 13; bold: true }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: console.log("Search:", searchField.text)
                    }
                }
            }
        }

        // ── map area ──
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 16
            color: "#0c1420"
            border.color: "#1a2a3a"
            border.width: 1
            clip: true

            // simulated grid for map placeholder
            Canvas {
                anchors.fill: parent
                onPaint: {
                    var ctx = getContext("2d");
                    ctx.reset();
                    ctx.strokeStyle = "#132030";
                    ctx.lineWidth = 0.5;
                    var step = 40;
                    for (var x = 0; x < width; x += step) {
                        ctx.beginPath();
                        ctx.moveTo(x, 0);
                        ctx.lineTo(x, height);
                        ctx.stroke();
                    }
                    for (var y = 0; y < height; y += step) {
                        ctx.beginPath();
                        ctx.moveTo(0, y);
                        ctx.lineTo(width, y);
                        ctx.stroke();
                    }

                    // simulated roads
                    ctx.strokeStyle = "#1a3050";
                    ctx.lineWidth = 3;
                    ctx.beginPath();
                    ctx.moveTo(0, height * 0.4);
                    ctx.lineTo(width * 0.3, height * 0.4);
                    ctx.lineTo(width * 0.5, height * 0.55);
                    ctx.lineTo(width, height * 0.55);
                    ctx.stroke();

                    ctx.beginPath();
                    ctx.moveTo(width * 0.3, 0);
                    ctx.lineTo(width * 0.3, height * 0.4);
                    ctx.lineTo(width * 0.3, height);
                    ctx.stroke();

                    ctx.beginPath();
                    ctx.moveTo(width * 0.7, 0);
                    ctx.lineTo(width * 0.7, height * 0.55);
                    ctx.lineTo(width * 0.7, height);
                    ctx.stroke();

                    // current position marker
                    ctx.fillStyle = "#00d4ff";
                    ctx.beginPath();
                    ctx.arc(width * 0.5, height * 0.55, 8, 0, 2 * Math.PI);
                    ctx.fill();
                    ctx.fillStyle = "#08081a";
                    ctx.beginPath();
                    ctx.arc(width * 0.5, height * 0.55, 4, 0, 2 * Math.PI);
                    ctx.fill();
                }
            }

            // map overlay label
            Rectangle {
                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 16
                width: mapLabel.width + 24
                height: 32
                radius: 16
                color: "#0e0e28"
                opacity: 0.9

                Text {
                    id: mapLabel
                    anchors.centerIn: parent
                    text: qsTr("\u5730\u56fe\u533a\u57df (\u5f85\u96c6\u6210)")
                    color: "#5577aa"
                    font.pixelSize: 12
                }
            }

            // zoom controls
            Column {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 16
                spacing: 4

                Rectangle {
                    width: 40; height: 40; radius: 8
                    color: "#0e0e28"; border.color: "#1a1a3e"
                    Text { anchors.centerIn: parent; text: "+"; color: "#ffffff"; font.pixelSize: 22 }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor }
                }
                Rectangle {
                    width: 40; height: 40; radius: 8
                    color: "#0e0e28"; border.color: "#1a1a3e"
                    Text { anchors.centerIn: parent; text: "\u2212"; color: "#ffffff"; font.pixelSize: 22 }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor }
                }
            }
        }

        // ── bottom route info bar ──
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 56
            radius: 12
            color: "#0e0e28"
            border.color: "#1a1a3e"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 20
                anchors.rightMargin: 20
                spacing: 30

                Column {
                    spacing: 2
                    Text { text: qsTr("\u8ddd\u79bb"); color: "#5577aa"; font.pixelSize: 11 }
                    Text { text: "-- km"; color: "#ffffff"; font { pixelSize: 16; bold: true } }
                }

                Rectangle { width: 1; height: 30; color: "#1a1a3e" }

                Column {
                    spacing: 2
                    Text { text: qsTr("\u9884\u8ba1\u65f6\u95f4"); color: "#5577aa"; font.pixelSize: 11 }
                    Text { text: "-- min"; color: "#ffffff"; font { pixelSize: 16; bold: true } }
                }

                Rectangle { width: 1; height: 30; color: "#1a1a3e" }

                Column {
                    spacing: 2
                    Text { text: qsTr("\u5230\u8fbe\u65f6\u95f4"); color: "#5577aa"; font.pixelSize: 11 }
                    Text { text: "--:--"; color: "#ffffff"; font { pixelSize: 16; bold: true } }
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    width: 100; height: 36; radius: 18
                    color: "#00d4ff"
                    Text {
                        anchors.centerIn: parent
                        text: qsTr("\u5f00\u59cb\u5bfc\u822a")
                        color: "#08081a"
                        font { pixelSize: 14; bold: true }
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor }
                }
            }
        }
    }
}
