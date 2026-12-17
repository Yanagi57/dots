import Quickshell
import Quickshell.Hyprland
import QtQuick
import qs.theme
import qs.services
import qs.widgets
import "../../lib/workspaces.js" as WS

// A digit per workspace; the active one becomes a gold pill.
// Workspaces holding work-mode windows are teal instead.
Island {
    id: root
    required property string screenName

    // Touchpads send many small deltas; switch once per mouse-wheel notch (120).
    property real wheelAccum: 0

    // appId from the Wayland handle is live; the IPC class can lag for new windows.
    readonly property var workIds: WS.workIds(Hyprland.toplevels.values.map(t => ({
        cls: t.wayland?.appId ?? t.lastIpcObject?.class ?? "",
        workspaceId: t.workspace?.id
    })))

    hoverable: false
    onWheel: w => {
        wheelAccum += w.angleDelta.y
        if (Math.abs(wheelAccum) < 120) return
        Compositor.focusWorkspace(wheelAccum > 0 ? "m-1" : "m+1")
        wheelAccum = 0
    }

    Repeater {
        model: WS.visible(Hyprland.workspaces.values, root.screenName)

        delegate: Rectangle {
            id: dot
            required property var modelData
            readonly property bool special: modelData.id < 0
            readonly property bool work: root.workIds.includes(modelData.id)

            // Inactive: bare digit in the state colour. Active: pill in that colour, dark digit.
            readonly property color accent: modelData.active ? (work ? Theme.teal : Theme.gold)
                 : modelData.urgent ? Theme.warning
                 : work ? Theme.teal
                 : special ? Theme.tealDim
                 : dotArea.containsMouse ? Theme.textSecondary
                 : Theme.textTertiary

            implicitWidth: modelData.active ? 24 : 14
            implicitHeight: 16
            radius: 8
            color: modelData.active ? accent : Qt.rgba(accent.r, accent.g, accent.b, 0)
            Behavior on implicitWidth { NumberAnimation { duration: Theme.animFast; easing.type: Easing.OutCubic } }
            Behavior on color { ColorAnimation { duration: Theme.animFast } }

            Text {
                anchors.centerIn: parent
                text: dot.special ? "S" : dot.modelData.id
                color: dot.modelData.active ? Theme.base : dot.accent
                font.family: Theme.fontFamily
                font.pixelSize: 11
                font.bold: true
                Behavior on color { ColorAnimation { duration: Theme.animFast } }
            }

            MouseArea {
                id: dotArea
                anchors.fill: parent
                anchors.margins: -2
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: dot.modelData.activate()
            }
        }
    }
}
