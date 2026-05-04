#pragma once

#include <QMenu>
#include <QObject>
#include <QProcess>
#include <QSystemTrayIcon>

#include "MainWindow.h"

class SystemTrayApp : public QObject
{

	Q_OBJECT

public:
	SystemTrayApp(QWidget* parent = nullptr);
signals:
	void trayActivated();

private slots:
	void handleTrayActivation();

private:
	QSystemTrayIcon* m_trayIcon;
	MainWindow* m_mainWindow;
};