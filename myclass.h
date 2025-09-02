#ifndef MYCLASS_H
#define MYCLASS_H
#include <QBrush>

class MyClass
{
public:
    MyClass();
    Q_INVOKABLE QBrush titleBrush() const;
};

#endif // MYCLASS_H
