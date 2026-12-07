#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QtGlobal>

#include "network/requestcontroller.hpp"

int main(int argc, char *argv[]){
    qputenv("QT_QUICK_CONTROLS_STYLE", QByteArrayLiteral("Basic"));
    QGuiApplication app(argc,argv);

    RequestController controller;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("requestController", &controller);
    engine.loadFromModule("APIWorkbench", "Main");
    return app.exec();
}
