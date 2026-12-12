import QtQuick

Item {
    id: telaBloqueio
    anchors.fill: parent

    // 1. Puxa a sua foto (Fundo.qml)
    Fundo {}

    // 2. Puxa a data e a hora (Relogio.qml)
    Relogio {}

    // 3. Puxa seu nome e a caixa de senha (CampoSenha.qml)
    CampoSenha {
        onSenhaEnviada: (senha) => {
            authenticator.tryUnlock(senha)
        }
    }

    // 4. Puxa os botões de desligar, reiniciar e suspender (BotoesEnergia.qml)
    BotoesEnergia {}
}
