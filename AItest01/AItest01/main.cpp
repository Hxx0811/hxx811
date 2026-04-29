#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "core/VehicleManager.h"
#include "models/VehicleData.h"
#include "utils/Logger.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setOrganizationName("CarSystem");
    app.setApplicationName("CarSystem");

    Logger::instance()->init("carsystem.log");
    Logger::instance()->info("Application starting...");

    QQmlApplicationEngine engine;

    qmlRegisterType<VehicleManager>("CarSystem", 1, 0, "VehicleManager");
    qmlRegisterType<VehicleData>("CarSystem", 1, 0, "VehicleData");

    const QUrl url(QStringLiteral("qrc:/ui/main.qml"));
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);

    engine.load(url);

    Logger::instance()->info("Application started successfully");
    return app.exec();
}
