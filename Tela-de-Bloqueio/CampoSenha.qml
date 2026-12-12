import QtQuick
import QtQuick.Controls as QQC2

Column {
    id: blocoSenha
    anchors.horizontalCenter: parent.horizontalCenter
    anchors.bottom: parent.bottom
    anchors.bottomMargin: 150
    spacing: 10

    signal senhaEnviada(string senha)

    // CAIXA DO NOME DE USUÁRIO (troque "alex pereira" pelo seu nome)
    Rectangle {
        width: 240
        height: 36
        radius: 8
        color: "#44ffffff"

        Text {
            anchors.centerIn: parent
            text: "alex pereira"
            color: "white"
            font.pixelSize: 14
            font.weight: Font.Medium
        }
    }

    // CAIXA DA SENHA
    QQC2.TextField {
        id: campoTexto
        width: 240
        height: 36
        echoMode: TextInput.Password
        color: "white"
        horizontalAlignment: TextInput.AlignHCenter
        focus: true

        background: Rectangle {
            color: "#44ffffff"
            radius: 8
        }

        Keys.onReturnPressed: blocoSenha.senhaEnviada(text)
        Keys.onEnterPressed: blocoSenha.senhaEnviada(text)
    }

    // BOTÃO LOGIN
    QQC2.Button {
        width: 240
        height: 36
        onClicked: blocoSenha.senhaEnviada(campoTexto.text)

        background: Rectangle {
            color: "#55ffffff"
            radius: 8
        }

        contentItem: Text {
            text: "Login"
            color: "white"
            font.pixelSize: 14
            font.weight: Font.Bold
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
    }
}
