#include "Logger.h"
#include <QDateTime>
#include <QDebug>

Logger *Logger::s_instance = nullptr;

Logger::Logger(QObject *parent)
    : QObject(parent)
    , m_initialized(false)
{
}

Logger *Logger::instance()
{
    if (!s_instance)
        s_instance = new Logger();
    return s_instance;
}

void Logger::init(const QString &logFile)
{
    QMutexLocker locker(&m_mutex);
    m_logFile.setFileName(logFile);
    if (m_logFile.open(QIODevice::Append | QIODevice::Text)) {
        m_stream.setDevice(&m_logFile);
        m_initialized = true;
    }
}

void Logger::debug(const QString &message) { log(DEBUG, message); }
void Logger::info(const QString &message) { log(INFO, message); }
void Logger::warning(const QString &message) { log(WARNING, message); }
void Logger::error(const QString &message) { log(ERROR, message); }

void Logger::log(LogLevel level, const QString &message)
{
    QMutexLocker locker(&m_mutex);
    static const char *levelStr[] = {"DEBUG", "INFO ", "WARN ", "ERROR"};

    QString entry = QString("[%1] [%2] %3")
                        .arg(QDateTime::currentDateTime().toString("yyyy-MM-dd hh:mm:ss.zzz"))
                        .arg(levelStr[level])
                        .arg(message);

    qDebug().noquote() << entry;

    if (m_initialized) {
        m_stream << entry << "\n";
        m_stream.flush();
    }
}
