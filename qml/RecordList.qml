// Copyright (c) 2026-present, Dwyco, Inc.
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this file,
// You can obtain one at https://mozilla.org/MPL/2.0/.

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import PoisonLog 1.0

Frame {
    id: root
    padding: 0

    background: Rectangle {
        color: Theme.panelBg
        radius: 8
        border.color: Theme.border
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            Label {
                text: "Records"
                font.pixelSize: 18
                font.bold: true
                color: Theme.textPrimary
            }
            Item {
                Layout.fillWidth: true
            }
            Label {
                text: App.recordCount
                color: Theme.textMuted
            }
        }

        Label {
            Layout.fillWidth: true
            text: "Newest first"
            font.pixelSize: 11
            color: Theme.textMuted
        }

        ListView {
            id: list
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 2
            model: App.recordsModel

            delegate: ItemDelegate {
                id: delegate
                width: list.width
                height: 78
                highlighted: App.mode === "record" && App.viewedRecordId === model.recordId
                onClicked: App.selectRecord(model.recordId)

                background: Rectangle {
                    radius: 6
                    color: delegate.highlighted ? Theme.listSelectedBg
                         : delegate.hovered ? Theme.listHoverBg : "transparent"
                }

                contentItem: Item {
                    Rectangle {
                        id: swatch
                        anchors.left: parent.left
                        anchors.leftMargin: 6
                        anchors.top: parent.top
                        anchors.bottom: parent.bottom
                        anchors.topMargin: 8
                        anchors.bottomMargin: 8
                        width: 6
                        radius: 3
                        color: model.color
                    }

                    Column {
                        anchors.left: swatch.right
                        anchors.leftMargin: 10
                        anchors.right: parent.right
                        anchors.rightMargin: 6
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 3

                        Text {
                            width: parent.width
                            text: (model.date || "") + "   " + (model.tag || "")
                            font.pixelSize: 13
                            font.bold: true
                            color: Theme.textPrimary
                            elide: Text.ElideRight
                        }

                        Text {
                            width: parent.width
                            text: model.notes && model.notes.length > 0
                                  ? model.notes.replace(/\n/g, " ")
                                  : "No notes"
                            font.pixelSize: 12
                            color: Theme.textSecondary
                            elide: Text.ElideRight
                            maximumLineCount: 2
                            wrapMode: Text.WordWrap
                        }
                    }
                }
            }

            Text {
                anchors.centerIn: parent
                width: parent.width - 30
                visible: list.count === 0
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: "Saved treatments will appear here."
                color: Theme.textMuted
            }
        }
    }
}
