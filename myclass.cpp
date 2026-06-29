#include "myclass.h"

MyClass::MyClass()
{

}
QBrush MyClass::titleBrush()const
{
    QBrush myStyle;
    myStyle.setColor(Qt::white);
    myStyle.setStyle(Qt::BrushStyle::SolidPattern);
    return myStyle;
}
