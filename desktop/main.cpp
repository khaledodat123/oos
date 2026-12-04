#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    app.setApplicationName("OOS");
    app.setApplicationVersion("0.1.0");
    app.setOrganizationName("OpenOS");

    QQmlApplicationEngine engine;

    engine.loadFromModule(
        "OOS.Desktop",
        "Main"
    );

    if (engine.rootObjects().isEmpty()) {
        return -1;
    }

    return app.exec();
}
