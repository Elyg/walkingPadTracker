#include "Logger.h"
#include <MyTest.h> // for test

int main()
{
	Log::setLoggerToDebug();
	logger->info("Hello, world!");
	auto test = MyTest(1);

	logger->info("Test: {}", test.getValue());
	Log::cleanLoggers();
}
