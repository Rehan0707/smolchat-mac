import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "."

Popup {
    id: dlg
    modal: true
    focus: true
    anchors.centerIn: Overlay.overlay
    width: Math.min(parent ? parent.width - 60 : 440, 440)
    height: Math.min(parent ? parent.height - 60 : 380, 380)
    padding: 0
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    Overlay.modal: Rectangle { color: Theme.overlay }
    background: C.Glass { radius: 20; fill: Theme.popup }
    enter: Transition {
        NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.fast }
        NumberAnimation { property: "scale"; from: 0.98; to: 1; duration: Theme.normal; easing.type: Easing.OutCubic }
    }
    exit: Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.fast } }

    contentItem: ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 12

        Accessible.role: Accessible.Dialog
        Accessible.name: "About SmolChat"

        Item {
            Layout.fillWidth: true
            implicitHeight: 24
            C.IconButton {
                anchors.right: parent.right
                iconName: "close"
                iconSize: 14
                implicitWidth: 26; implicitHeight: 26
                accessibleName: "Close About dialog"
                onClicked: dlg.close()
            }
        }

        Image {
            Layout.alignment: Qt.AlignHCenter
            source: "../resources/assets/logo/logo-157.png"
            sourceSize: Qt.size(80, 80)
            width: 80; height: 80
            fillMode: Image.PreserveAspectFit
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 3
            Text {
                text: "SmolChat"
                color: Theme.text
                font.pixelSize: Theme.fontXl
                font.weight: Font.Bold
                Layout.alignment: Qt.AlignHCenter
            }
            Text {
                text: "Version " + (backend ? backend.appVersion : "0.1.0")
                color: Theme.textSecondary
                font.pixelSize: Theme.fontSm
                Layout.alignment: Qt.AlignHCenter
            }
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: "Private, offline chat with the Smol family of models on your Mac."
            color: Theme.textTertiary
            font.pixelSize: Theme.fontSm
            wrapMode: Text.Wrap
        }

        Rectangle {
            visible: backend && backend.hardwareSummary !== ""
            Layout.alignment: Qt.AlignHCenter
            implicitWidth: hwText.implicitWidth + 20
            implicitHeight: 28
            radius: 14
            color: Theme.brandSoft
            border.color: Qt.rgba(Theme.brand.r, Theme.brand.g, Theme.brand.b, 0.25)
            Text {
                id: hwText
                anchors.centerIn: parent
                text: backend ? backend.hardwareSummary : ""
                color: Theme.brand
                font.pixelSize: Theme.fontXs
                font.weight: Font.Medium
            }
        }

        Item { Layout.fillHeight: true }

        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "© 2026 SmolWorks · Apache-2.0"
                color: Theme.textTertiary
                font.pixelSize: Theme.fontXs
                Layout.fillWidth: true
            }
            C.Pill {
                text: "GitHub"
                iconName: "external"
                onClicked: Qt.openUrlExternally("https://github.com/smollabs/smolchat-mac")
            }
        }
    }
}
