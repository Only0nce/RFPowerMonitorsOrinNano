import QtQuick 2.10
import QtGraphicalEffects 1.0

Item {
    id: root
    opacity: 1

    // ---- theme: mono high-contrast + aggressive font ----
    property real  cornerRadius: 12
    property color cText: "#FFFFFF"
    property string fontAggressive: "Kanit Black, Kanit ExtraBold, Kanit, Noto Sans Thai, Noto Sans, Tahoma, Sans-Serif"

    // // ---- base image (hidden; ใช้เป็น source ให้เอฟเฟกต์) ----
    // Image {
    //     id: image
    //     anchors.fill: parent
    //     source: "images/background.jpeg"
    //     fillMode: Image.PreserveAspectCrop
    //     smooth: true
    //     mipmap: true
    //     rotation: 180
    //     visible: false
    // }

    // ---- grayscale + contrast boost ----
    // Desaturate {
    //     id: bw
    //     anchors.fill: parent
    //     source: image
    //     desaturation: 0.2
    // }
    // BrightnessContrast {
    //     id: highContrast
    //     anchors.fill: parent
    //     source: bw
    //     contrast: 0.30    // เข้มขึ้น (0.3–0.5 กำลังดี)
    //     brightness: 0.00
    // }

    // ---- rounded corners mask ----
    Rectangle {
        id: maskRect
        anchors.fill: parent
        radius: cornerRadius
        color: "white"
        visible: false
    }
    OpacityMask {
        id: roundedBackground
        anchors.fill: parent
        // source: highContrast
        maskSource: maskRect
    }

    // ---- black haze ทับบาง ๆ ให้คอนทราสต์ชัดขึ้น ----
    Rectangle {
        anchors.fill: parent
        radius: cornerRadius
        color: "#FFFFFF"
        opacity: 0.8
    }
}
