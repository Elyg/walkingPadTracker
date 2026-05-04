#include "MainWindow.h"

#include "Logger.h" // for logger
#include <format>   // for std::format

MainWindow::MainWindow(QObject* parent) : QDialog(nullptr), m_test(1)
{
	logger->debug("MainWindow constructor called");
	logger->info("MyTest: {}", m_test.getValue());

	// Set Main Window properties
	this->setWindowTitle("Qt + CMake + Conan Test");
	this->resize(298, 200);

	// Create layout and widgets
	m_layout = new QVBoxLayout();
	m_label = new QLabel("Value Here!");
	m_button = new QPushButton("Click me!");

	// Connect signals to slots
	connect(m_button,
	        &QPushButton::clicked,
	        this,
	        &MainWindow::onMyButtonClicked);

	// Add widgets to layout
	m_layout->addWidget(m_label);
	m_layout->addWidget(m_button);
	this->setLayout(m_layout);

	logger->debug("MainWindow setup completed");
}

MainWindow::~MainWindow() {}

void MainWindow::onMyButtonClicked()
{
	logger->debug("My Button clicked!");

	const auto testString = std::format("Hello, {}!", m_test.getValue() * 2);
	m_label->setText(QString::fromStdString(testString));

	// emit signal for future slots
	emit myButtonClicked();
}
