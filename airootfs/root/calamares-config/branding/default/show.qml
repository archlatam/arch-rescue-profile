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

    // Paleta Catppuccin Mocha, coherente con niri/GTK/Qt del live.
    QtObject {
        id: c
        readonly property string base:     "#1e1e2e"
        readonly property string mantle:   "#181825"
        readonly property string text:     "#cdd6f4"
        readonly property string mauve:    "#cba6f7"
        readonly property string blue:     "#89b4fa"
        readonly property string green:    "#a6e3a1"
        readonly property string surface1: "#45475a"
    }

    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
        clip: true
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 28
        width: parent.width - 40
        text: "Installing CoreOS Linux...."
        color: c.text
        font.pixelSize: 13
        wrapMode: Text.WordWrap
        horizontalAlignment: Text.AlignHCenter
    }
}