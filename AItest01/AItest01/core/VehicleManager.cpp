#include "VehicleManager.h"
#include "HardwareInterface.h"
#include "../utils/Logger.h"

VehicleManager::VehicleManager(QObject *parent)
    : QObject(parent)
    , m_speed(0)
    , m_rpm(0)
    , m_fuelLevel(75)
    , m_engineTemp(25)
    , m_totalMileage(12580.5)
    , m_gear("P")
    , m_engineRunning(false)
    , m_leftTurnSignal(false)
    , m_rightTurnSignal(false)
    , m_headlightsOn(false)
    , m_hardware(new HardwareInterface(this))
    , m_updateTimer(new QTimer(this))
{
    connect(m_updateTimer, &QTimer::timeout, this, &VehicleManager::updateVehicleData);
    m_updateTimer->setInterval(100);
}

VehicleManager::~VehicleManager() {}

int VehicleManager::speed() const { return m_speed; }
int VehicleManager::rpm() const { return m_rpm; }
int VehicleManager::fuelLevel() const { return m_fuelLevel; }
int VehicleManager::engineTemp() const { return m_engineTemp; }
double VehicleManager::totalMileage() const { return m_totalMileage; }
QString VehicleManager::gear() const { return m_gear; }
bool VehicleManager::engineRunning() const { return m_engineRunning; }
bool VehicleManager::leftTurnSignal() const { return m_leftTurnSignal; }
bool VehicleManager::rightTurnSignal() const { return m_rightTurnSignal; }
bool VehicleManager::headlightsOn() const { return m_headlightsOn; }

void VehicleManager::setLeftTurnSignal(bool on)
{
    if (m_leftTurnSignal != on) {
        m_leftTurnSignal = on;
        if (on) {
            m_rightTurnSignal = false;
            emit rightTurnSignalChanged();
        }
        emit leftTurnSignalChanged();
    }
}

void VehicleManager::setRightTurnSignal(bool on)
{
    if (m_rightTurnSignal != on) {
        m_rightTurnSignal = on;
        if (on) {
            m_leftTurnSignal = false;
            emit leftTurnSignalChanged();
        }
        emit rightTurnSignalChanged();
    }
}

void VehicleManager::setHeadlightsOn(bool on)
{
    if (m_headlightsOn != on) {
        m_headlightsOn = on;
        emit headlightsOnChanged();
    }
}

void VehicleManager::startEngine()
{
    if (!m_engineRunning) {
        m_engineRunning = true;
        m_hardware->startSimulation();
        m_updateTimer->start();
        emit engineRunningChanged();
        Logger::instance()->info("Engine started");
    }
}

void VehicleManager::stopEngine()
{
    if (m_engineRunning) {
        m_engineRunning = false;
        m_updateTimer->stop();
        m_hardware->stopSimulation();
        m_speed = 0;
        m_rpm = 0;
        emit speedChanged();
        emit rpmChanged();
        emit engineRunningChanged();
        Logger::instance()->info("Engine stopped");
    }
}

void VehicleManager::setGear(const QString &gear)
{
    if (m_gear != gear) {
        m_gear = gear;
        m_hardware->setGear(gear);
        emit gearChanged();
        Logger::instance()->info("Gear changed to: " + gear);
    }
}

void VehicleManager::updateVehicleData()
{
    int newSpeed = m_hardware->getSpeed();
    int newRpm = m_hardware->getRpm();
    int newFuel = m_hardware->getFuelLevel();
    int newTemp = m_hardware->getEngineTemp();

    if (m_speed != newSpeed) {
        m_speed = newSpeed;
        emit speedChanged();
    }
    if (m_rpm != newRpm) {
        m_rpm = newRpm;
        emit rpmChanged();
    }
    if (m_fuelLevel != newFuel) {
        m_fuelLevel = newFuel;
        emit fuelLevelChanged();
    }
    if (m_engineTemp != newTemp) {
        m_engineTemp = newTemp;
        emit engineTempChanged();
    }

    m_totalMileage += m_speed * 0.1 / 3600.0;
    emit totalMileageChanged();
}
