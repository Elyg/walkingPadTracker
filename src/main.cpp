#include "Utils.h"
#include <MyTest.h> // for test

#include <QApplication>
#include <QWidget>
#include <QVBoxLayout>
#include <QPushButton>
#include <QLabel>

auto logger = Utils::getLogger("main");

int main(int argc, char *argv[])
{
	logger.info("Hello, world!");
	auto test = MyTest(1);

	logger.info("Test: {}\n", test.getValue());

	// Initialize Qt Application
	QApplication app(argc, argv);

	// Create main widget
	QWidget window;
	window.setWindowTitle("Qt + Conan Template");
	window.resize(300, 200);

	// Create layout and widgets
	QVBoxLayout *layout = new QVBoxLayout();
	
	QLabel *label = new QLabel("Hello from Qt!");
	QPushButton *button = new QPushButton("Click me!");

	// Connect button to a simple action
	QObject::connect(button, &QPushButton::clicked, [&label]() {
		label->setText("Button clicked!");
	});

	// Add widgets to layout
	layout->addWidget(label);
	layout->addWidget(button);

	// Set layout to window
	window.setLayout(layout);

	// Show window
	window.show();

	// Run Qt event loop
	return app.exec();
}
