#pragma once

#include <QDialog>     // for QDialog
#include <QLabel>      // for QLabel
#include <QPushButton> // for QPushButton
#include <QVBoxLayout> // for QVBoxLayout
#include <QWidget>     // for QWidget

#include "MyTest.h" // for MyTest

class MainWindow : public QDialog
{

	Q_OBJECT

public:
	MainWindow(QWidget* parent = nullptr);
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
