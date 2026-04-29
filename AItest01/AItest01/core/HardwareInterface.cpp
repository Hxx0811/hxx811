#include "HardwareInterface.h"
#include <QRandomGenerator>
#include <QtMath>

HardwareInterface::HardwareInterface(QObject *parent)
    : QObject(parent)
    , m_simulatedSpeed(0)
    , m_targetSpeed(0)
    , m_simulatedRpm(0)
    , m_simulatedFuel(75)
    , m_simulatedTemp(25)
    , m_targetTemp(88)
    , m_gear("P")
    , m_running(false)
    , m_tickCount(0)
{
}

void HardwareInterface::startSimulation()
{
    m_running = true;
    m_simulatedRpm = 800;
    m_tickCount = 0;
}

void HardwareInterface::stopSimulation()
{
    m_running = false;
    m_simulatedSpeed = 0;
    m_simulatedRpm = 0;
}

void HardwareInterface::setGear(const QString &gear)
{
    m_gear = gear;
    if (gear == "P" || gear == "N") {
        m_targetSpeed = 0;
    }
}

int HardwareInterface::getSpeed()
{
    if (!m_running) return 0;

    m_tickCount++;

    if (m_gear == "D") {
        if (m_tickCount % 60 == 0) {
            m_targetSpeed = QRandomGenerator::global()->bounded(20, 120);
        }
        if (m_simulatedSpeed < m_targetSpeed) {
            m_simulatedSpeed = qMin(m_simulatedSpeed + QRandomGenerator::global()->bounded(1, 3), m_targetSpeed);
        } else if (m_simulatedSpeed > m_targetSpeed) {
            m_simulatedSpeed = qMax(m_simulatedSpeed - QRandomGenerator::global()->bounded(1, 4), m_targetSpeed);
        }
    } else if (m_gear == "R") {
        m_targetSpeed = 15;
        if (m_simulatedSpeed < m_targetSpeed)
            m_simulatedSpeed++;
        else if (m_simulatedSpeed > m_targetSpeed)
            m_simulatedSpeed--;
    } else {
        if (m_simulatedSpeed > 0)
            m_simulatedSpeed -= qMin(m_simulatedSpeed, 2);
    }

    return qBound(0, m_simulatedSpeed, 220);
}

int HardwareInterface::getRpm()
{
    if (!m_running) return 0;

    if (m_gear == "P" || m_gear == "N") {
        // Idle: gentle fluctuation between ~750 and ~880
        int idle = 800 + QRandomGenerator::global()->bounded(-50, 81);
        m_simulatedRpm += (idle - m_simulatedRpm) / 4;
    } else if (m_gear == "R") {
        // Reverse: low rpm around 1000-1200
        int targetRpm = 1050 + QRandomGenerator::global()->bounded(-80, 81);
        m_simulatedRpm += (targetRpm - m_simulatedRpm) / 5;
    } else {
        // Drive: base 900, rises with speed, capped at ~4800 RPM for realism
        int targetRpm = 900 + (int)(m_simulatedSpeed * 28) + QRandomGenerator::global()->bounded(-60, 61);
        targetRpm = qBound(900, targetRpm, 4800);
        m_simulatedRpm += (targetRpm - m_simulatedRpm) / 5;
    }

    return qBound(0, (int)m_simulatedRpm, 5000);
}

int HardwareInterface::getFuelLevel()
{
    if (m_running && m_tickCount % 300 == 0 && m_simulatedFuel > 0) {
        m_simulatedFuel--;
    }
    return qBound(0, m_simulatedFuel, 100);
}

int HardwareInterface::getEngineTemp()
{
    if (m_running && m_simulatedTemp < m_targetTemp) {
        if (m_tickCount % 20 == 0)
            m_simulatedTemp++;
    }

    int noise = QRandomGenerator::global()->bounded(-1, 2);
    return qBound(0, m_simulatedTemp + noise, 120);
}
