#include <QApplication> // for QApplication

#include "Logger.h"     // for logger
#include "MainWindow.h" // for MainWindow

int main(int argc, char* argv[])
{
	Log::setLoggerToDebug();
	logger->info("Starting application");

	// Create Qt Application first
	QApplication app(argc, argv);

	// Initialize window
	auto mainWindow = MainWindow();
	mainWindow.show();
	int exitCode = app.exec();

	// Cleanup
	Log::cleanLoggers();
	return exitCode;
}
