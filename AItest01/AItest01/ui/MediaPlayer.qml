import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property bool isPlaying: false
    property int currentTrackIndex: 0
    property real playProgress: 0.0

    readonly property var playlist: [
        { title: "\u591c\u7a7a\u4e2d\u6700\u4eae\u7684\u661f", artist: "Demo Artist", duration: "4:32" },
        { title: "\u5f00\u5f80\u6625\u5929\u7684\u5217\u8f66", artist: "Demo Band",   duration: "3:58" },
        { title: "\u5149\u5f71\u4e4b\u95f4",       artist: "Demo Singer", duration: "5:10" },
        { title: "\u5c71\u6d77\u7684\u7ea6\u5b9a",       artist: "Demo Music",  duration: "4:05" },
        { title: "\u665a\u98ce\u5e8f\u66f2",         artist: "Demo Piano",  duration: "3:42" }
    ]

    Timer {
        interval: 100; running: isPlaying; repeat: true
        onTriggered: {
            playProgress = Math.min(1.0, playProgress + 0.001);
            if (playProgress >= 1.0) nextTrack();
        }
    }

    function nextTrack() {
        currentTrackIndex = (currentTrackIndex + 1) % playlist.length;
        playProgress = 0;
    }

    function prevTrack() {
        currentTrackIndex = (currentTrackIndex - 1 + playlist.length) % playlist.length;
        playProgress = 0;
    }

    Rectangle { anchors.fill: parent; color: "#08081a" }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 32

        // ── left: album art + now playing ──
        ColumnLayout {
            Layout.preferredWidth: parent.width * 0.42
            Layout.fillHeight: true
            spacing: 20

            // album art placeholder
            Rectangle {
                Layout.preferredWidth: Math.min(parent.width, 320)
                Layout.preferredHeight: Layout.preferredWidth
                Layout.alignment: Qt.AlignHCenter
                radius: 20
                color: "#0e0e28"
                border.color: "#1a1a3e"; border.width: 1

                Rectangle {
                    anchors.centerIn: parent
                    width: parent.width * 0.6; height: width
                    radius: width / 2
                    color: "#141430"
                    border.color: "#222244"; border.width: 2

                    rotation: isPlaying ? _rotAngle : _rotAngle
                    property real _rotAngle: 0

                    RotationAnimation on _rotAngle {
                        running: isPlaying
                        from: 0; to: 360
                        duration: 8000
                        loops: Animation.Infinite
                    }

                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.2; height: width
                        radius: width / 2
                        color: "#08081a"
                        border.color: "#333355"; border.width: 1
                    }

                    // disc grooves
                    Repeater {
                        model: 4
                        Rectangle {
                            anchors.centerIn: parent
                            width: parent.width * (0.35 + index * 0.15)
                            height: width; radius: width / 2
                            color: "transparent"
                            border.color: "#1a1a3a"; border.width: 0.5
                        }
                    }
                }
            }

            // track info
            Column {
                Layout.alignment: Qt.AlignHCenter
                spacing: 6

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: playlist[currentTrackIndex].title
                    color: "#ffffff"
                    font { pixelSize: 22; bold: true }
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: playlist[currentTrackIndex].artist
                    color: "#5577aa"
                    font.pixelSize: 14
                }
            }

            // progress bar
            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 30

                Text {
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    text: formatTime(playProgress * 280)
                    color: "#5577aa"; font.pixelSize: 11
                }
                Text {
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    text: playlist[currentTrackIndex].duration
                    color: "#5577aa"; font.pixelSize: 11
                }

                Rectangle {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    height: 6; radius: 3; color: "#141430"

                    Rectangle {
                        width: parent.width * playProgress
                        height: parent.height; radius: 3
                        color: "#00d4ff"
                        Behavior on width { NumberAnimation { duration: 100 } }
                    }

                    Rectangle {
                        x: parent.width * playProgress - 7
                        anchors.verticalCenter: parent.verticalCenter
                        width: 14; height: 14; radius: 7
                        color: "#00d4ff"
                        border.color: "#ffffff"; border.width: 2
                        visible: isPlaying || playProgress > 0
                    }

                    MouseArea {
                        anchors.fill: parent
                        anchors.margins: -8
                        onClicked: function(mouse) {
                            playProgress = Math.max(0, Math.min(1, mouse.x / parent.width));
                        }
                    }
                }
            }

            // playback controls
            Row {
                Layout.alignment: Qt.AlignHCenter
                spacing: 28

                // previous
                Rectangle {
                    width: 48; height: 48; radius: 24
                    color: controlPrevMa.pressed ? "#1a1a3e" : "#0e0e28"
                    border.color: "#1a1a3e"
                    Text { anchors.centerIn: parent; text: "\u23ee"; color: "#ffffff"; font.pixelSize: 20 }
                    MouseArea { id: controlPrevMa; anchors.fill: parent; onClicked: prevTrack() }
                }

                // play / pause
                Rectangle {
                    width: 64; height: 64; radius: 32
                    color: controlPlayMa.pressed ? "#009bc0" : "#00d4ff"
                    Text {
                        anchors.centerIn: parent
                        text: isPlaying ? "\u23f8" : "\u25b6"
                        color: "#08081a"; font.pixelSize: 26
                    }
                    MouseArea { id: controlPlayMa; anchors.fill: parent; onClicked: isPlaying = !isPlaying }
                }

                // next
                Rectangle {
                    width: 48; height: 48; radius: 24
                    color: controlNextMa.pressed ? "#1a1a3e" : "#0e0e28"
                    border.color: "#1a1a3e"
                    Text { anchors.centerIn: parent; text: "\u23ed"; color: "#ffffff"; font.pixelSize: 20 }
                    MouseArea { id: controlNextMa; anchors.fill: parent; onClicked: nextTrack() }
                }
            }
        }

        // ── right: playlist ──
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 12

            Text {
                text: qsTr("\u64ad\u653e\u5217\u8868")
                color: "#5577aa"
                font { pixelSize: 15; bold: true }
            }

            ListView {
                id: playlistView
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: playlist
                currentIndex: currentTrackIndex
                spacing: 4

                delegate: Rectangle {
                    width: playlistView.width
                    height: 56
                    radius: 10
                    color: index === currentTrackIndex ? "#141438" : (playlistItemMa.containsMouse ? "#0e0e28" : "transparent")
                    border.color: index === currentTrackIndex ? "#1a1a4e" : "transparent"
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        spacing: 12

                        Text {
                            text: (index + 1).toString().padStart(2, '0')
                            color: index === currentTrackIndex ? "#00d4ff" : "#3a4a5a"
                            font { pixelSize: 14; family: "Consolas" }
                        }

                        Column {
                            Layout.fillWidth: true
                            spacing: 2
                            Text {
                                text: modelData.title
                                color: index === currentTrackIndex ? "#00d4ff" : "#cccccc"
                                font { pixelSize: 14; bold: index === currentTrackIndex }
                            }
                            Text {
                                text: modelData.artist
                                color: "#5577aa"
                                font.pixelSize: 11
                            }
                        }

                        Text {
                            text: modelData.duration
                            color: "#5577aa"
                            font { pixelSize: 12; family: "Consolas" }
                        }

                        Text {
                            text: (index === currentTrackIndex && isPlaying) ? "\u25b6" : ""
                            color: "#00d4ff"
                            font.pixelSize: 12
                        }
                    }

                    MouseArea {
                        id: playlistItemMa
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            currentTrackIndex = index;
                            playProgress = 0;
                            isPlaying = true;
                        }
                    }
                }
            }

            // volume control
            RowLayout {
                Layout.fillWidth: true
                spacing: 12

                Text { text: "\u266a"; color: "#5577aa"; font.pixelSize: 16 }

                Slider {
                    id: volumeSlider
                    Layout.fillWidth: true
                    from: 0; to: 100; value: 65

                    background: Rectangle {
                        x: volumeSlider.leftPadding
                        y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                        width: volumeSlider.availableWidth; height: 4; radius: 2
                        color: "#141430"
                        Rectangle {
                            width: volumeSlider.visualPosition * parent.width
                            height: parent.height; radius: 2; color: "#00d4ff"
                        }
                    }
                    handle: Rectangle {
                        x: volumeSlider.leftPadding + volumeSlider.visualPosition * (volumeSlider.availableWidth - width)
                        y: volumeSlider.topPadding + volumeSlider.availableHeight / 2 - height / 2
                        width: 16; height: 16; radius: 8
                        color: "#00d4ff"; border.color: "#ffffff"; border.width: 2
                    }
                }

                Text {
                    text: Math.round(volumeSlider.value) + "%"
                    color: "#ffffff"
                    font { pixelSize: 12; family: "Consolas" }
                    Layout.preferredWidth: 36
                }
            }
        }
    }

    function formatTime(seconds) {
        var m = Math.floor(seconds / 60);
        var s = Math.floor(seconds % 60);
        return m + ":" + s.toString().padStart(2, '0');
    }
}
