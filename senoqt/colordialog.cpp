#include "colordialog.h"
#include "ui_colordialog.h"

ColorDialog::ColorDialog(QWidget *parent)
  : QDialog(parent)
  , ui(new Ui::ColorDialog)
{
  ui->setupUi(this);
}

ColorDialog::~ColorDialog()
{
  delete ui;
}

int ColorDialog::getR(){
  return ui->horizontalSliderR->value();
}

int ColorDialog::getG(){
  return ui->horizontalSliderG->value();
}

int ColorDialog::getB(){
  return ui->horizontalSliderB->value();
}
