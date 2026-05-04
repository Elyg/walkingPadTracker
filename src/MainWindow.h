#pragma once

#include "MyTest.h"    // for MyTest
#include <QDialog>     // for QDialog
#include <QLabel>      // for QLabel
#include <QObject>     // for QObject
#include <QPushButton> // for QPushButton
#include <QVBoxLayout> // for QVBoxLayout
#include <QWidget>     // for QWidget

class MainWindow : public QDialog
{

	Q_OBJECT

public:
	MainWindow(QObject* parent = nullptr);
	~MainWindow();
signals:
	void myButtonClicked();

private slots:
	void onMyButtonClicked();

private:
	QVBoxLayout* m_layout;
	QLabel* m_label;
	QPushButton* m_button;

	MyTest m_test;
};
