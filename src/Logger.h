#pragma once

#include <mutex>                             // for call_once
#include <spdlog/sinks/stdout_color_sinks.h> // for spdlog::stdout_colour_mt
#include <spdlog/spdlog.h>                   // for spdlog::logger
#include <string>                            // for string
#include <unordered_map>                     // for unordered_map

namespace Log
{

struct LoggerState
{
	std::once_flag m_flag;
	std::shared_ptr<spdlog::logger> m_logger;
};

using LoggerStateMap = std::unordered_map<std::string, LoggerState>;

inline LoggerStateMap& getLoggerStateMap()
{
	static LoggerStateMap loggerStateMap;
	return loggerStateMap;
}

inline std::shared_ptr<spdlog::logger>
getLogger(const std::string& loggerName = "default")
{
	auto logger = spdlog::get(loggerName);
	if(logger)
	{
		return logger;
	}
	auto& loggerStateMap = getLoggerStateMap();
	auto& loggerState = loggerStateMap[loggerName];

	std::call_once(loggerState.m_flag,
	               [&]() { spdlog::stdout_color_mt(loggerName); });

	logger = spdlog::get(loggerName);
	return logger;
}

inline void setLoggerToDebug()
{
	auto logger = getLogger();
	logger->set_level(spdlog::level::debug);
}

inline void cleanLoggers() { spdlog::drop_all(); }
} // namespace Log
// Inline variable (C++17) - avoids multiple definition errors
inline auto logger = Log::getLogger();
inline auto progressLogger = Log::getLogger("progress");