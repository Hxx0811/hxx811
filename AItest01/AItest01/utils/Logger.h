#ifndef LOGGER_H
#define LOGGER_H

#include <QObject>
#include <QFile>
#include <QTextStream>
#include <QMutex>

class Logger : public QObject
{
    Q_OBJECT
public:
    enum LogLevel { DEBUG, INFO, WARNING, ERROR };

    static Logger *instance();

    void init(const QString &logFile);
    void debug(const QString &message);
    void info(const QString &message);
    void warning(const QString &message);
    void error(const QString &message);

private:
    explicit Logger(QObject *parent = nullptr);
    void log(LogLevel level, const QString &message);

    static Logger *s_instance;
    QFile m_logFile;
    QTextStream m_stream;
    QMutex m_mutex;
    bool m_initialized;
};

#endif // LOGGER_H
