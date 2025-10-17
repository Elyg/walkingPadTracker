#include "Utils.h"
#include <MyTest.h> // for test

auto logger = Utils::getLogger("main");

int main()
{
	logger.info("Hello, world!");
	auto test = MyTest(1);

	logger.info("Test: {}", test.getValue());
}
