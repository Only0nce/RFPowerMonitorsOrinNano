import QtQuick 2.9
import QtQuick.Layouts 1.0
import QtCharts 2.1

Item {
    id: root
    width: 640
    height: 480

    property int numpoints: 628;
    property double step: 0.01;

    Timer {
        id: timer;
        interval: 1;
        repeat: true;
        onTriggered: {
            draw( xAxis, yAxis, lineSeries, lineSeries.at(0).y );
        }
    }

    function draw(xax, yax, lineSeries, dataPoint){
        lineSeries.remove(0);
        xax.min = xax.min + step;
        xax.max = xax.max + step;

        var x = lineSeries.at(lineSeries.count-1).x + step ;
        lineSeries.append( x, dataPoint );
        if(dataPoint > yax.max){
            yax.max = dataPoint +1;
        } else if(dataPoint < yax.min){
            yax.min = dataPoint -1;
        }
    }

    ChartView {
        id: chartView
        anchors.fill: parent
        antialiasing: true
        plotAreaColor: "#00000000"
        legend {
            visible: false
            alignment: Qt.AlignBottom
        }
        margins {
            bottom : 0
            left : 0
            right : 0
            top : 0
        }

        ValueAxis {
            id: xAxis
            min: 0
            max: numpoints * step + (numpoints*step)/6;
            visible: false
            tickCount: 5
            minorTickCount: 5
        }

        ValueAxis {
            id: yAxis
            min: 0
            max: 10
            visible: false
            tickCount: 5
            minorTickCount: 5
        }

        LineSeries {
            id: lineSeries
            color: "blue"
            name: "Line Series"
            axisX: xAxis
            axisY: yAxis
        }
    }

    Component.onCompleted: {
        for (var i = 0; i < numpoints; i++) {
            lineSeries.append(i*step, Math.sin(i*step) * 3 + 5);
        }
        timer.start()
    }
}
