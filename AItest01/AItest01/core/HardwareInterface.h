#ifndef HARDWAREINTERFACE_H
#define HARDWAREINTERFACE_H

#include <QObject>

class HardwareInterface : public QObject
{
    Q_OBJECT
public:
    explicit HardwareInterface(QObject *parent = nullptr);

    int getSpeed();
    int getRpm();
    int getFuelLevel();
    int getEngineTemp();

    void startSimulation();
    void stopSimulation();
    void setGear(const QString &gear);

private:
    int m_simulatedSpeed;
    int m_targetSpeed;
    int m_simulatedRpm;
    int m_simulatedFuel;
    int m_simulatedTemp;
    int m_targetTemp;
    QString m_gear;
    bool m_running;
    int m_tickCount;
};

#endif // HARDWAREINTERFACE_H
