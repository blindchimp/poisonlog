// Copyright (c) 2026-present, Dwyco, Inc.
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this file,
// You can obtain one at https://mozilla.org/MPL/2.0/.

pragma Singleton

import QtQuick

QtObject {
    id: theme

    readonly property bool isDark: Application.styleHints.colorScheme === Qt.ColorScheme.Dark

    // Surfaces
    readonly property color windowBg: isDark ? "#151b17" : "#edf2ee"
    readonly property color toolbarBg: isDark ? "#1d2620" : "#e4ece6"
    readonly property color panelBg: isDark ? "#1f2822" : "#ffffff"
    readonly property color cardBg: isDark ? "#26312a" : "#f3f6f4"
    readonly property color inputBg: isDark ? "#141a16" : "#ffffff"
    readonly property color mapFrameBg: isDark ? "#0f1411" : "#26342b"

    // Borders & dividers
    readonly property color border: isDark ? "#3d4d42" : "#c5d1c8"
    readonly property color borderStrong: isDark ? "#5d7364" : "#8ea193"
    readonly property color divider: isDark ? "#334138" : "#cdd8cf"
    readonly property color shadow: isDark ? "#000000" : "#202b23"

    // Text
    readonly property color textPrimary: isDark ? "#eef3ef" : "#18241b"
    readonly property color textSecondary: isDark ? "#c8d6cb" : "#35483a"
    readonly property color textMuted: isDark ? "#a4b6a8" : "#4f6354"
    readonly property color textDisabled: isDark ? "#748478" : "#748378"
    readonly property color placeholderText: isDark ? "#8ca091" : "#637568"
    readonly property color accentText: isDark ? "#7fd88c" : "#1b5e20"
    readonly property color errorText: isDark ? "#ff8a80" : "#a61c1c"
    readonly property color textOnAccent: "#ffffff"

    // Controls & accents
    readonly property color accent: isDark ? "#2e7d3c" : "#1f6e2d"
    readonly property color accentHover: isDark ? "#379447" : "#195a25"
    readonly property color accentPressed: isDark ? "#256630" : "#13481d"
    readonly property color buttonBg: isDark ? "#2e3b32" : "#f0f4f1"
    readonly property color buttonHover: isDark ? "#3a4b3f" : "#e1eae3"
    readonly property color buttonPressed: isDark ? "#253129" : "#d2ded5"
    readonly property color buttonText: isDark ? "#eef3ef" : "#18241b"
    readonly property color buttonDisabledBg: isDark ? "#232c26" : "#e8ede9"
    readonly property color buttonDisabledText: isDark ? "#7a897e" : "#6e7c71"

    // Lists & swatches
    readonly property color listSelectedBg: isDark ? "#2d4d35" : "#d4ead9"
    readonly property color listHoverBg: isDark ? "#29352d" : "#ebf2ed"
    readonly property color swatchSelectedBorder: isDark ? "#f5f8f6" : "#18241b"
    readonly property color swatchUnselectedBorder: isDark ? "#5d7364" : "#9eb0a2"

    // Overlays & tooltips
    readonly property color mapOverlayBg: isDark ? "#e61a221c" : "#e6ffffff"
    readonly property color mapOverlayText: isDark ? "#eef3ef" : "#18241b"
    readonly property color tooltipBg: isDark ? "#eef3ef" : "#1f2b22"
    readonly property color tooltipText: isDark ? "#18241b" : "#f4f7f5"
}
