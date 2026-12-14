/* === This file is part of Calamares - <https://calamares.io> ===
 *
 *   SPDX-FileCopyrightText: 2015 Teo Mrnjavac <teo@kde.org>
 *   SPDX-FileCopyrightText: 2018 Adriaan de Groot <groot@kde.org>
 *   SPDX-License-Identifier: GPL-3.0-or-later
 *
 *   Calamares is Free Software: see the License-Identifier above.
 *
 */

import QtQuick 2.0;

Item {
    id: root

    function onActivate() { }
    function onLeave() { }

    // Paleta CoreOS: grafito + naranja del logo (corelinux.svg).
    QtObject {
        id: c
        readonly property string base:     "#1b1f27"
        readonly property string mantle:   "#14171c"
        readonly property string text:     "#e8edf4"
        readonly property string subtext:  "#aab4c2"
        readonly property string orange:   "#ff9a1f"
        readonly property string amber:    "#ffb547"
        readonly property string graphite: "#5f6b7a"
    }

    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
        clip: true
    }

    Image {
        source: "logo.png"
        width: 140
        height: 140
        fillMode: Image.PreserveAspectFit
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 70
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 230
        text: "Instalando CoreOS Linux…"
        color: c.amber
        font.pixelSize: 22
        font.bold: true
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 40
        width: parent.width - 80
        text: "Do not turn off the device. The installation may take a few minutes."
        color: c.subtext
        font.pixelSize: 13
        wrapMode: Text.WordWrap
        horizontalAlignment: Text.AlignHCenter
    }
}
