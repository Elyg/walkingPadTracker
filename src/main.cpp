#include <QApplication> // for QApplication

#include "Logger.h"        // for logger
#include "SystemTrayApp.h" // for For SystemTrayApp

int main(int argc, char* argv[])
{
	Log::setLoggerToDebug();
	logger->info("Starting application");

	// Create Qt Application first
	QApplication app(argc, argv);
	// Set application properties for system tray
	app.setQuitOnLastWindowClosed(false);
	app.setApplicationName("WalkingPadTracker");
	app.setApplicationVersion("1.0");
	app.setOrganizationName("Elyg");

	// Initialize window
	if(!QSystemTrayIcon::isSystemTrayAvailable())
	{
		logger->critical("System tray is not supported on this platform.");
		return 1;
	}
	auto trayApp = SystemTrayApp();
	int exitCode = app.exec();

	// Cleanup
	Log::cleanLoggers();
	return exitCode;
}
