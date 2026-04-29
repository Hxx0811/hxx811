QT += quick multimedia

CONFIG += c++17

SOURCES += \
    main.cpp \
    core/VehicleManager.cpp \
    core/HardwareInterface.cpp \
    models/VehicleData.cpp \
    utils/Logger.cpp

HEADERS += \
    core/VehicleManager.h \
    core/HardwareInterface.h \
    models/VehicleData.h \
    utils/Logger.h

RESOURCES += qml.qrc

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
