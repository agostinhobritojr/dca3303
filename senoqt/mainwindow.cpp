#include "mainwindow.h"
#include "ui_mainwindow.h"
#include "colordialog.h"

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

  connect(ui->horizontalSliderFreq,
          SIGNAL(valueChanged(int)),
          ui->widgetPlotter,
          SLOT(mudaFrequencia(int)));

  connect(ui->widgetPlotter,
          SIGNAL(mudaX(int)),
          ui->lcdNumberX,
          SLOT(display(int)));

  connect(ui->widgetPlotter,
          SIGNAL(mudaY(int)),
          ui->lcdNumberY,
          SLOT(display(int)));

  connect(ui->actionMudaCor,
          SIGNAL(triggered(bool)),
          this,
          SLOT(mudaCor()));

}

MainWindow::~MainWindow()
{
  delete ui;
}

void MainWindow::mudaCor(){
  ColorDialog dialog;
  int cor[3];
  if(dialog.exec() == QDialog::Accepted){
    cor[0] = dialog.getR();
    cor[1] = dialog.getG();
    cor[2] = dialog.getB();
    ui->widgetPlotter->mudaCor(cor);
    qDebug() << "apertou ok";
  }
  else{
    qDebug() << "apertou cancel";
  }
//  qDebug() << "chamou mudacor\n";
}












