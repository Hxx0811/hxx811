import QtQuick 2.15

Item {
    id: root

    property real value: 0
    property real minValue: 0
    property real maxValue: 220
    property string unit: "km/h"
    property string label: ""
    property color accentColor: "#00d4ff"
    property real warningThreshold: -1
    property real dangerThreshold: -1

    property real _startAngle: 135
    property real _sweepAngle: 270
    property real _animatedValue: value

    Behavior on _animatedValue {
        NumberAnimation { duration: 180; easing.type: Easing.OutCubic }
    }

    onValueChanged: _animatedValue = value

    Canvas {
        id: canvas
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d");
            var cx = width / 2;
            var cy = height / 2;
            var outerRadius = Math.min(cx, cy) - 4;
            var arcRadius = outerRadius - 12;

            ctx.reset();

            var startRad = degToRad(root._startAngle - 90);
            var endRad = degToRad(root._startAngle + root._sweepAngle - 90);

            // outer dark ring
            ctx.beginPath();
            ctx.arc(cx, cy, outerRadius, 0, 2 * Math.PI);
            ctx.fillStyle = "#0e0e24";
            ctx.fill();

            ctx.beginPath();
            ctx.arc(cx, cy, outerRadius, 0, 2 * Math.PI);
            ctx.strokeStyle = "#1a1a3e";
            ctx.lineWidth = 1.5;
            ctx.stroke();

            // background arc track
            ctx.beginPath();
            ctx.arc(cx, cy, arcRadius, startRad, endRad);
            ctx.strokeStyle = "#1e1e3a";
            ctx.lineWidth = 10;
            ctx.lineCap = "round";
            ctx.stroke();

            // scale tick marks
            var totalTicks = 11;
            for (var i = 0; i <= totalTicks; i++) {
                var tickAngle = root._startAngle + (root._sweepAngle / totalTicks) * i;
                var rad = degToRad(tickAngle - 90);
                var innerR = arcRadius - 14;
                var outerR = arcRadius - 4;

                ctx.beginPath();
                ctx.moveTo(cx + innerR * Math.cos(rad), cy + innerR * Math.sin(rad));
                ctx.lineTo(cx + outerR * Math.cos(rad), cy + outerR * Math.sin(rad));
                ctx.strokeStyle = "#3a3a5a";
                ctx.lineWidth = (i % 2 === 0) ? 2 : 1;
                ctx.lineCap = "butt";
                ctx.stroke();

                // number labels on even ticks
                if (i % 2 === 0) {
                    var labelR = arcRadius - 26;
                    var lx = cx + labelR * Math.cos(rad);
                    var ly = cy + labelR * Math.sin(rad);
                    var tickVal = Math.round(root.minValue + (root.maxValue - root.minValue) * i / totalTicks);
                    ctx.font = Math.max(9, root.width * 0.04) + "px sans-serif";
                    ctx.fillStyle = "#556688";
                    ctx.textAlign = "center";
                    ctx.textBaseline = "middle";
                    ctx.fillText(tickVal.toString(), lx, ly);
                }
            }

            // value arc with gradient color
            var ratio = (root._animatedValue - root.minValue) / (root.maxValue - root.minValue);
            ratio = Math.max(0, Math.min(1, ratio));
            var valueEndAngle = root._startAngle + root._sweepAngle * ratio;
            var valueEndRad = degToRad(valueEndAngle - 90);

            if (ratio > 0.005) {
                var arcColor = root.accentColor;
                if (root.dangerThreshold >= 0 && root._animatedValue >= root.dangerThreshold)
                    arcColor = "#ff3333";
                else if (root.warningThreshold >= 0 && root._animatedValue >= root.warningThreshold)
                    arcColor = "#ff8800";

                var gradient = ctx.createLinearGradient(
                    cx - arcRadius, cy, cx + arcRadius, cy);
                gradient.addColorStop(0, Qt.lighter(arcColor, 1.3));
                gradient.addColorStop(1, arcColor);

                ctx.beginPath();
                ctx.arc(cx, cy, arcRadius, startRad, valueEndRad);
                ctx.strokeStyle = gradient;
                ctx.lineWidth = 10;
                ctx.lineCap = "round";
                ctx.stroke();

                // glow effect
                ctx.beginPath();
                ctx.arc(cx, cy, arcRadius, startRad, valueEndRad);
                ctx.strokeStyle = Qt.rgba(
                    Qt.lighter(arcColor, 1.5).r,
                    Qt.lighter(arcColor, 1.5).g,
                    Qt.lighter(arcColor, 1.5).b, 0.15);
                ctx.lineWidth = 18;
                ctx.lineCap = "round";
                ctx.stroke();
            }

            // needle indicator dot at the tip of the arc
            if (ratio > 0.005) {
                var dotX = cx + arcRadius * Math.cos(valueEndRad);
                var dotY = cy + arcRadius * Math.sin(valueEndRad);
                ctx.beginPath();
                ctx.arc(dotX, dotY, 5, 0, 2 * Math.PI);
                ctx.fillStyle = "#ffffff";
                ctx.fill();
            }

            // inner circle fill
            var innerFillR = arcRadius - 38;
            ctx.beginPath();
            ctx.arc(cx, cy, innerFillR, 0, 2 * Math.PI);
            ctx.fillStyle = "#08081a";
            ctx.fill();
        }

        function degToRad(deg) { return deg * Math.PI / 180; }
    }

    // center value display
    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -parent.height * 0.04
        text: Math.round(root._animatedValue)
        color: "#ffffff"
        font.pixelSize: parent.height * 0.22
        font.bold: true
        font.family: "Consolas"
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.verticalCenter
        anchors.topMargin: parent.height * 0.08
        text: root.unit
        color: "#556688"
        font.pixelSize: parent.height * 0.07
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: parent.height * 0.14
        text: root.label
        color: "#445566"
        font.pixelSize: parent.height * 0.06
    }

    on_AnimatedValueChanged: canvas.requestPaint()
    Component.onCompleted: canvas.requestPaint()
}
