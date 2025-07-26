#pragma once

#include <iostream>

class MyTest
{
public:
	MyTest(int test);

	void print() const;
	int getValue();

private:
	int m_test = 0;
};
