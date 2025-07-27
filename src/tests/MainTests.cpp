#include "MyTest.h" // Include your library's header
#include <gtest/gtest.h>

TEST(TestFixture, ExampleTest)
{
	MyTest test1 = MyTest(0);
	EXPECT_EQ(test1.getValue(), 0); // Example assertion
}
