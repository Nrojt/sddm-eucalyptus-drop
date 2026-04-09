// Copyright at EOF

import QtQuick 2.11
import QtQuick.Layouts 1.11
import SddmComponents 2.0 as SDDM

Item {
    id: formContainer
    SDDM.TextConstants { id: textConstants }

    property int p: config.ScreenPadding
    property string a: config.FormPosition
    property alias systemButtonVisibility: input.actionAreaVisible
    property alias clockVisibility: clock.visible
    property bool virtualKeyboardActive

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width
        spacing: root.font.pointSize * 0.75

        Clock {
            id: clock
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredHeight: implicitHeight
            Layout.leftMargin: p != "0" ? a == "left" ? -p : a == "right" ? p : 0 : 0
        }

        UserAvatar {
            id: userAvatar
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredHeight: height
            Layout.topMargin: root.font.pointSize * 0.25
            currentUserIndex: input.selectedUserIndex
        }

        Input {
            id: input
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredHeight: implicitHeight
            Layout.leftMargin: p != "0" ? a == "left" ? -p : a == "right" ? p : 0 : 0
            Layout.topMargin: virtualKeyboardActive ? -height * 0.35 : 0
        }

    }

}

// This file is part of SDDM Eucalyptus Drop.
// A theme for the Simple Display Desktop Manager.
//
// Copyright (C) 2018–2020 Marian Arlt
// Copyright (C) 2020–2024 Matt Jolly <matt.jolly@footclan.ninja>
//
// SDDM Eucalyptus Drop is free software: you can redistribute it and/or modify it
// under the terms of the GNU General Public License as published by the
// Free Software Foundation, either version 3 of the License, or any later version.
//
// You are required to preserve this and any additional legal notices, either
// contained in this file or in other files that you received along with
// SDDM Eucalyptus Drop that refer to the author(s) in accordance with
// sections §4, §5 and specifically §7b of the GNU General Public License.
//
// SDDM Eucalyptus Drop is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with SDDM Eucalyptus Drop. If not, see <https://www.gnu.org/licenses/>
