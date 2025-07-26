#include "MyTest.h"

MyTest::MyTest(int test) : m_test{0} {}

int MyTest::getValue() { return m_test; }

void MyTest::print() const { std::cout << "Test: " << m_test << std::endl; };
