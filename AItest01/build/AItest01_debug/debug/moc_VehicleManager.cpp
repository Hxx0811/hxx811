/****************************************************************************
** Meta object code from reading C++ file 'VehicleManager.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.10.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../AItest01/core/VehicleManager.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'VehicleManager.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.10.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN14VehicleManagerE_t {};
} // unnamed namespace

template <> constexpr inline auto VehicleManager::qt_create_metaobjectdata<qt_meta_tag_ZN14VehicleManagerE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "VehicleManager",
        "speedChanged",
        "",
        "rpmChanged",
        "fuelLevelChanged",
        "engineTempChanged",
        "totalMileageChanged",
        "gearChanged",
        "engineRunningChanged",
        "leftTurnSignalChanged",
        "rightTurnSignalChanged",
        "headlightsOnChanged",
        "updateVehicleData",
        "startEngine",
        "stopEngine",
        "setGear",
        "gear",
        "speed",
        "rpm",
        "fuelLevel",
        "engineTemp",
        "totalMileage",
        "engineRunning",
        "leftTurnSignal",
        "rightTurnSignal",
        "headlightsOn"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'speedChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'rpmChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'fuelLevelChanged'
        QtMocHelpers::SignalData<void()>(4, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'engineTempChanged'
        QtMocHelpers::SignalData<void()>(5, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'totalMileageChanged'
        QtMocHelpers::SignalData<void()>(6, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'gearChanged'
        QtMocHelpers::SignalData<void()>(7, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'engineRunningChanged'
        QtMocHelpers::SignalData<void()>(8, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'leftTurnSignalChanged'
        QtMocHelpers::SignalData<void()>(9, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'rightTurnSignalChanged'
        QtMocHelpers::SignalData<void()>(10, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'headlightsOnChanged'
        QtMocHelpers::SignalData<void()>(11, 2, QMC::AccessPublic, QMetaType::Void),
        // Slot 'updateVehicleData'
        QtMocHelpers::SlotData<void()>(12, 2, QMC::AccessPrivate, QMetaType::Void),
        // Method 'startEngine'
        QtMocHelpers::MethodData<void()>(13, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'stopEngine'
        QtMocHelpers::MethodData<void()>(14, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'setGear'
        QtMocHelpers::MethodData<void(const QString &)>(15, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 16 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'speed'
        QtMocHelpers::PropertyData<int>(17, QMetaType::Int, QMC::DefaultPropertyFlags, 0),
        // property 'rpm'
        QtMocHelpers::PropertyData<int>(18, QMetaType::Int, QMC::DefaultPropertyFlags, 1),
        // property 'fuelLevel'
        QtMocHelpers::PropertyData<int>(19, QMetaType::Int, QMC::DefaultPropertyFlags, 2),
        // property 'engineTemp'
        QtMocHelpers::PropertyData<int>(20, QMetaType::Int, QMC::DefaultPropertyFlags, 3),
        // property 'totalMileage'
        QtMocHelpers::PropertyData<double>(21, QMetaType::Double, QMC::DefaultPropertyFlags, 4),
        // property 'gear'
        QtMocHelpers::PropertyData<QString>(16, QMetaType::QString, QMC::DefaultPropertyFlags, 5),
        // property 'engineRunning'
        QtMocHelpers::PropertyData<bool>(22, QMetaType::Bool, QMC::DefaultPropertyFlags, 6),
        // property 'leftTurnSignal'
        QtMocHelpers::PropertyData<bool>(23, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 7),
        // property 'rightTurnSignal'
        QtMocHelpers::PropertyData<bool>(24, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 8),
        // property 'headlightsOn'
        QtMocHelpers::PropertyData<bool>(25, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 9),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<VehicleManager, qt_meta_tag_ZN14VehicleManagerE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject VehicleManager::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN14VehicleManagerE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN14VehicleManagerE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN14VehicleManagerE_t>.metaTypes,
    nullptr
} };

void VehicleManager::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<VehicleManager *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->speedChanged(); break;
        case 1: _t->rpmChanged(); break;
        case 2: _t->fuelLevelChanged(); break;
        case 3: _t->engineTempChanged(); break;
        case 4: _t->totalMileageChanged(); break;
        case 5: _t->gearChanged(); break;
        case 6: _t->engineRunningChanged(); break;
        case 7: _t->leftTurnSignalChanged(); break;
        case 8: _t->rightTurnSignalChanged(); break;
        case 9: _t->headlightsOnChanged(); break;
        case 10: _t->updateVehicleData(); break;
        case 11: _t->startEngine(); break;
        case 12: _t->stopEngine(); break;
        case 13: _t->setGear((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::speedChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::rpmChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::fuelLevelChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::engineTempChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::totalMileageChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::gearChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::engineRunningChanged, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::leftTurnSignalChanged, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::rightTurnSignalChanged, 8))
            return;
        if (QtMocHelpers::indexOfMethod<void (VehicleManager::*)()>(_a, &VehicleManager::headlightsOnChanged, 9))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<int*>(_v) = _t->speed(); break;
        case 1: *reinterpret_cast<int*>(_v) = _t->rpm(); break;
        case 2: *reinterpret_cast<int*>(_v) = _t->fuelLevel(); break;
        case 3: *reinterpret_cast<int*>(_v) = _t->engineTemp(); break;
        case 4: *reinterpret_cast<double*>(_v) = _t->totalMileage(); break;
        case 5: *reinterpret_cast<QString*>(_v) = _t->gear(); break;
        case 6: *reinterpret_cast<bool*>(_v) = _t->engineRunning(); break;
        case 7: *reinterpret_cast<bool*>(_v) = _t->leftTurnSignal(); break;
        case 8: *reinterpret_cast<bool*>(_v) = _t->rightTurnSignal(); break;
        case 9: *reinterpret_cast<bool*>(_v) = _t->headlightsOn(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 7: _t->setLeftTurnSignal(*reinterpret_cast<bool*>(_v)); break;
        case 8: _t->setRightTurnSignal(*reinterpret_cast<bool*>(_v)); break;
        case 9: _t->setHeadlightsOn(*reinterpret_cast<bool*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *VehicleManager::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *VehicleManager::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN14VehicleManagerE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int VehicleManager::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 14)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 14;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 14)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 14;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 10;
    }
    return _id;
}

// SIGNAL 0
void VehicleManager::speedChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void VehicleManager::rpmChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}

// SIGNAL 2
void VehicleManager::fuelLevelChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 2, nullptr);
}

// SIGNAL 3
void VehicleManager::engineTempChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 3, nullptr);
}

// SIGNAL 4
void VehicleManager::totalMileageChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 4, nullptr);
}

// SIGNAL 5
void VehicleManager::gearChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 5, nullptr);
}

// SIGNAL 6
void VehicleManager::engineRunningChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void VehicleManager::leftTurnSignalChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void VehicleManager::rightTurnSignalChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}

// SIGNAL 9
void VehicleManager::headlightsOnChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 9, nullptr);
}
QT_WARNING_POP
