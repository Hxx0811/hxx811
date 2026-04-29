#include "VehicleData.h"

VehicleData::VehicleData(QObject *parent)
    : QObject(parent)
    , m_vin("LSVAU2180N2123456")
    , m_model(QStringLiteral("\u667a\u80fd\u7535\u52a8SUV"))
    , m_year(2026)
    , m_color(QStringLiteral("\u661f\u7a7a\u84dd"))
{
}

QString VehicleData::vin() const { return m_vin; }
QString VehicleData::model() const { return m_model; }
int VehicleData::year() const { return m_year; }
QString VehicleData::color() const { return m_color; }
