#pragma once

#include <spdlog/sinks/stdout_color_sinks.h>
#include <spdlog/spdlog.h>
#include <string>

namespace Utils
{
auto& getLogger(std::string loggerName = "default")
{
	static auto logger = [=]()
	{
		auto logger = spdlog::stdout_color_mt(loggerName);
		return logger;
	}();
	return *logger;
}
} // namespace Utils
