import QtQuick
import org.kde.plasma.core as PlasmaCore

Column {
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.top: parent.top
    anchors.topMargin: 80

    PlasmaCore.DataSource {
        id: relogio
        engine: "time"
        connectedSources: ["Local"]
        interval: 1000
    }

    // BLOCO DA HORA (mude aqui o estilo da hora)
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: Qt.formatTime(relogio.data.Local.DateTime, "hh:mm")
        color: "white"
        font.family: "Sans"
        font.pixelSize: 72
        font.weight: Font.Light
    }

    // BLOCO DA DATA (mude aqui o estilo da data)
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: Qt.formatDate(relogio.data.Local.DateTime, "dddd, d 'de' MMMM")
        color: "white"
        font.family: "Sans"
        font.pixelSize: 18
    }
}
