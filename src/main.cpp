#include <QApplication>
#include <QWidget>
#include <QVBoxLayout>
#include <QLabel>
#include <QPushButton>

#include "Logger.h"
#include "MyTest.h" // for test


int main(int argc, char *argv[])
{
	Log::setLoggerToDebug();
	logger->info("Hello, world!");
	auto test = MyTest(1);
	logger->info("Test: {}\n", test.getValue());

	// Create Qt Application
	QApplication app(argc, argv);

	// Create main widget
	QWidget window;
	window.setWindowTitle("Qt + CMake + Conan Test");
	window.resize(300, 200);

	// Create layout and widgets
	QVBoxLayout *layout = new QVBoxLayout();
	QLabel *label = new QLabel(QString("MyTest value: %1").arg(test.getValue()));
	QPushButton *button = new QPushButton("Click me!");

	// Connect button to lambda
	QObject::connect(button, &QPushButton::clicked, [&label, &test]() {
		label->setText(QString("Button clicked! MyTest: %1").arg(test.getValue() * 2));
	});

	// Add widgets to layout
	layout->addWidget(label);
	layout->addWidget(button);
	window.setLayout(layout);

	// Show window and run app
	window.show();
	int exitCode = app.exec();

	Log::cleanLoggers();
	return exitCode;
}
