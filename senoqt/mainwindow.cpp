#include "mainwindow.h"
#include "ui_mainwindow.h"

MainWindow::MainWindow(
  QWidget *parent)
  : QMainWindow(parent)
  , ui(new Ui::MainWindow)
{
  ui->setupUi(this);
  ui->widgetPlotter->mudaAmplitude(80);

  connect(ui->horizontalSliderAmp,
          SIGNAL(valueChanged(int)),
          ui->widgetPlotter,
          SLOT(mudaAmplitude(int)));

  connect(ui->horizontalSliderVel,
          SIGNAL(valueChanged(int)),
          ui->widgetPlotter,
          SLOT(mudaVelocidade(int)));
}

MainWindow::~MainWindow()
{
  delete ui;
}
