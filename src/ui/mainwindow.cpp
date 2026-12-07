#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[]){
    QGuiApplication app(argc,argv);
    QQmlApplicationEngine engine;
    engine.loadFromModule("poop-manager", "Main");
    return app.exec
}
// i swear bruh i fucking hate qt widgets, qtquick is a creation. sent from heaven