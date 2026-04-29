#ifndef VEHICLEDATA_H
#define VEHICLEDATA_H

#include <QObject>
#include <QString>

class VehicleData : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString vin READ vin CONSTANT)
    Q_PROPERTY(QString model READ model CONSTANT)
    Q_PROPERTY(int year READ year CONSTANT)
    Q_PROPERTY(QString color READ color CONSTANT)

public:
    explicit VehicleData(QObject *parent = nullptr);

    QString vin() const;
    QString model() const;
    int year() const;
    QString color() const;

private:
    QString m_vin;
    QString m_model;
    int m_year;
    QString m_color;
};

#endif // VEHICLEDATA_H
