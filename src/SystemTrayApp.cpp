#include "SystemTrayApp.h"
#include "Logger.h"
#include "MainWindow.h"

#include <QApplication>
#include <QStyle>

SystemTrayApp::SystemTrayApp(QWidget* parent)
    : QObject(parent), m_mainWindow(new MainWindow(this))
{

	// Setup the System Tray Icon
	m_trayIcon = new QSystemTrayIcon(this);
	// Use a standard, simple icon
	QIcon icon = QApplication::style()->standardIcon(QStyle::SP_DriveHDIcon);
	m_trayIcon->setIcon(icon);
	m_trayIcon->setToolTip("Simple Status Display");

	// Setup the Context Menu (Right-Click Menu)
	auto* quitAction = new QAction("&Quit", this);
	connect(quitAction, &QAction::triggered, qApp, &QCoreApplication::quit);

	auto* trayMenu = new QMenu;
	trayMenu->addAction(quitAction);
	m_trayIcon->setContextMenu(trayMenu);

	// Connect the activation signal (Left-Click)
	connect(m_trayIcon,
	        &QSystemTrayIcon::activated,
	        this,
	        &SystemTrayApp::handleTrayActivation);

	// Show the icon
	m_trayIcon->show();
}

void SystemTrayApp::handleTrayActivation()
{
	logger->debug("Window Activated!");
	m_mainWindow->show();
}
