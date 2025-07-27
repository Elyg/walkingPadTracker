#include "MyTest.h"
#include <fmt/base.h>

MyTest::MyTest(int test) : m_test{0} {}

int MyTest::getValue() { return m_test; }

void MyTest::print() const { fmt::print("Test: "); };
