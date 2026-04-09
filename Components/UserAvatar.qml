// Copyright at EOF

import QtQuick 2.11

Item {
    id: avatar

    property int currentUserIndex: -1

    width: Math.round(root.font.pointSize * 5)
    height: width

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Qt.rgba(1, 1, 1, 0.08)
        border.width: 2
        border.color: root.palette.text

        Image {
            anchors.centerIn: parent
            width: parent.width * 0.4
            height: width
            source: Qt.resolvedUrl("../Assets/User.svgz")
            fillMode: Image.PreserveAspectFit
            mipmap: true
        }
    }

    Repeater {
        model: userModel

        delegate: Rectangle {
            anchors.fill: parent
            radius: width / 2
            color: "transparent"
            border.width: 2
            border.color: root.palette.text
            clip: true
            visible: index === avatar.currentUserIndex && !!model.icon

            Image {
                anchors.fill: parent
                source: model.icon
                asynchronous: true
                cache: true
                fillMode: Image.PreserveAspectCrop
                mipmap: true
            }
        }
    }
}

// This file is part of SDDM Eucalyptus Drop.
// A theme for the Simple Display Desktop Manager.
