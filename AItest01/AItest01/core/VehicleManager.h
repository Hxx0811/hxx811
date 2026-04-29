#ifndef VEHICLEMANAGER_H
#define VEHICLEMANAGER_H

#include <QObject>
#include <QTimer>

class HardwareInterface;

class VehicleManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int speed READ speed NOTIFY speedChanged)
    Q_PROPERTY(int rpm READ rpm NOTIFY rpmChanged)
    Q_PROPERTY(int fuelLevel READ fuelLevel NOTIFY fuelLevelChanged)
    Q_PROPERTY(int engineTemp READ engineTemp NOTIFY engineTempChanged)
    Q_PROPERTY(double totalMileage READ totalMileage NOTIFY totalMileageChanged)
    Q_PROPERTY(QString gear READ gear NOTIFY gearChanged)
    Q_PROPERTY(bool engineRunning READ engineRunning NOTIFY engineRunningChanged)
    Q_PROPERTY(bool leftTurnSignal READ leftTurnSignal WRITE setLeftTurnSignal NOTIFY leftTurnSignalChanged)
    Q_PROPERTY(bool rightTurnSignal READ rightTurnSignal WRITE setRightTurnSignal NOTIFY rightTurnSignalChanged)
    Q_PROPERTY(bool headlightsOn READ headlightsOn WRITE setHeadlightsOn NOTIFY headlightsOnChanged)

public:
    explicit VehicleManager(QObject *parent = nullptr);
    ~VehicleManager();

    int speed() const;
    int rpm() const;
    int fuelLevel() const;
    int engineTemp() const;
    double totalMileage() const;
    QString gear() const;
    bool engineRunning() const;
    bool leftTurnSignal() const;
    bool rightTurnSignal() const;
    bool headlightsOn() const;

    void setLeftTurnSignal(bool on);
    void setRightTurnSignal(bool on);
    void setHeadlightsOn(bool on);

    Q_INVOKABLE void startEngine();
    Q_INVOKABLE void stopEngine();
    Q_INVOKABLE void setGear(const QString &gear);

signals:
    void speedChanged();
    void rpmChanged();
    void fuelLevelChanged();
    void engineTempChanged();
    void totalMileageChanged();
    void gearChanged();
    void engineRunningChanged();
    void leftTurnSignalChanged();
    void rightTurnSignalChanged();
    void headlightsOnChanged();

private slots:
    void updateVehicleData();

private:
    int m_speed;
    int m_rpm;
    int m_fuelLevel;
    int m_engineTemp;
    double m_totalMileage;
    QString m_gear;
    bool m_engineRunning;
    bool m_leftTurnSignal;
    bool m_rightTurnSignal;
    bool m_headlightsOn;

    HardwareInterface *m_hardware;
    QTimer *m_updateTimer;
};

#endif // VEHICLEMANAGER_H
