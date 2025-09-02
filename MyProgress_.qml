import QtQuick 2.8
import QtQml 2.8

Item {
    id: root

    width: size
    height: 10

    property int size: 300               // The size of the circle in pixel
    property real arcBegin: 0            // start arc angle in degree
    property real arcEnd: 100             // end arc angle in degree
    property real bgarcEnd: 100            // end arc angle in degree
    property real arcOffset: 0           // rotation
    property bool showBackground: false  // a full circle as a background of the arc
    property string colorCircle: "#81D4FA"
    property string colorBackground: "#3081d4fa"
    property bool colorStye: true
    property int numcolorStye: 1
    property alias beginAnimation: animationArcBegin.enabled
    property alias endAnimation: animationArcEnd.enabled
    property double strengthRed: 10
    property double strengthYellow: 50
    property int animationDuration: 500

    onArcBeginChanged: {
        console.log("arcBegin:",arcBegin)
        canvas.requestPaint()
        if (arcBegin < 0)
            arcBegin = 0
    }
    // onArcEndChanged:{
    //     canvas.requestPaint()
    //     if (numcolorStye > 2){
    //         if (arcEnd >= strengthRed)
    //             numcolorStye = 5
    //         else if (arcEnd >= strengthYellow)
    //             numcolorStye = 4
    //         else
    //             numcolorStye = 3

    //     }
    //     console.log("arcEnd:",arcEnd)
    //     console.log("numcolorStye:",numcolorStye)
    // }

    onArcEndChanged: {
        canvas.requestPaint()

        // อัปเดตโหมดไฟจราจรอัตโนมัติเมื่อ numcolorStye > 2
        // if (numcolorStye > 2) {
            var ratio   = (bgarcEnd > 0) ? (arcEnd / bgarcEnd) : 0
            ratio       = Math.max(0, Math.min(1, ratio))
            var percent = ratio * 100
            // แม็พ: <strengthRed = แดง, <strengthYellow = ส้ม, อื่นๆ = เขียว
            if (percent >= strengthRed)
                numcolorStye = 5   // แดง
            else if (percent >= strengthYellow && percent < strengthRed)
                numcolorStye = 4   // ส้ม
            else
                numcolorStye = 3   // เขียว
        // }

            // console.log("vswr strengthYellow:",strengthYellow," strengthRed:",strengthRed, " percent:", percent, " ratio:",ratio, " numcolorStye:;",numcolorStye)
    }


    Behavior on arcBegin {
       id: animationArcBegin
       enabled: true
       NumberAnimation {
           duration: root.animationDuration
           easing.type: Easing.InOutCubic
       }
    }

    Behavior on arcEnd {
       id: animationArcEnd
       enabled: true
       NumberAnimation {
           duration: root.animationDuration
           easing.type: Easing.InOutCubic
       }
    }

    Canvas {
        id: canvas
        anchors.fill: parent
        contextType: "2d"
        rotation: parent.arcOffset

        onPaint: {
            var ctx = getContext("2d")
            var w = canvas.width
            var h = canvas.height
            // ใช้ค่าจาก root ให้ชัดเจน
            var end_bg = root.bgarcEnd
            var end    = root.arcEnd

            // พื้นหลัง
            ctx.clearRect(0, 0, w, h)
            ctx.fillStyle = root.colorBackground
            ctx.fillRect(0, 0, w, h)

            // สัดส่วน 0..1 และเปอร์เซ็นต์
            var ratio   = (end_bg > 0) ? (end / end_bg) : 0
            ratio       = Math.max(0, Math.min(1, ratio))
            var percent = ratio * 10
            // console.log("percent:",percent," ratio:",ratio," ratio * 10:",ratio * 10)
            if(percent <= 1){
                percent = 0
            }

            // เลือกสี: ถ้า numcolorStye 0..2 = ใช้กราเดียนต์เดิม, ถ้า >=3 = เขียว/ส้ม/แดง
            numcolorStye = 0
            root.numcolorStye = 0
            var fillStyle
            if (root.numcolorStye <= 2 && root.colorStye) {
                var g = ctx.createLinearGradient(0, 0, w, 0)
                if (root.numcolorStye === 0) {
                    g.addColorStop(0, root.colorCircle)
                    g.addColorStop(1, root.colorCircle)
                } else if (root.numcolorStye === 1) {
                    g.addColorStop(0, '#1DE9B6')
                    g.addColorStop(.5, '#1DE9B6')
                    g.addColorStop(.75, 'Yellow')
                    g.addColorStop(1, 'Red')
                } else { // numcolorStye === 2
                    g.addColorStop(0, '#1DE9B6')
                    g.addColorStop(.25, '#1DE9B6')
                    g.addColorStop(.5, '#1DE9B6')
                    g.addColorStop(.75, 'Red')
                    g.addColorStop(1, 'Red')
                }
                fillStyle = g
            } else {
                // โหมดไฟจราจร 3=เขียว 4=ส้ม 5=แดง หรือคำนวณจาก threshold
                var levelColor
                if (root.numcolorStye === 5)       levelColor = '#E53935'  // แดง
                else if (root.numcolorStye === 4)  levelColor = '#FFB300'  // ส้ม
                else if (root.numcolorStye === 3)  levelColor = '#00C853'  // เขียว
                else {
                    // ถ้าไม่ได้ล็อคด้วย 3..5 ให้ตัดสินจากเปอร์เซ็นต์
                    if (percent >= root.strengthRed)        levelColor = '#E53935'  // แดง
                    else if (percent >= root.strengthYellow && percent < root.strengthRed) levelColor = '#FFB300' // ส้ม
                    else                                     levelColor = '#00C853' // เขียว
                }
                fillStyle = levelColor
            }

            // console.log("levelColorvswr strengthYellow:",strengthYellow," strengthRed:",strengthRed, " percent:", percent, " ratio:",ratio , " levelColor::", levelColor, " numcolorStye:;",numcolorStye)

            ctx.fillStyle = fillStyle
            ctx.fillRect(0, 0, w*percent, h)
        }
    }
}
