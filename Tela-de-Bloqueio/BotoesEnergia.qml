import QtQuick
import org.kde.plasma.workspace.sessions as Sessions

Row {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: 50
    spacing: 24

    Sessions.SessionManagement { id: energia }

    Repeater {
        model: [
            { texto: "Desligar", icone: "⏻", acao: () => energia.requestShutdown() },
            { texto: "Reiniciar", icone: "↻", acao: () => energia.requestReboot() },
            { texto: "Suspender", icone: "⏸", acao: () => energia.suspend() }
        ]

        delegate: Column {
            spacing: 4
            Rectangle {
                width: 38
                height: 38
                radius: 19
                color: "transparent"
                border.color: "#88ffffff"
                border.width: 1
                anchors.horizontalCenter: parent.horizontalCenter

                Text {
                    anchors.centerIn: parent
                    text: modelData.icone
                    color: "#ccffffff"
                    font.pixelSize: 16
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: modelData.acao()
                }
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: modelData.texto
                color: "#aaffffff"
                font.pixelSize: 11
            }
        }
    }
}
