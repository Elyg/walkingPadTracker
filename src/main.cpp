#include <fmt/base.h> // for print
#include <fmt/format.h>

#include <MyTest.h> // for test

int main()
{
	fmt::print("Hello, world!\n");
	auto test = MyTest(1);

	fmt::print("Test: {}", test.getValue());
}
