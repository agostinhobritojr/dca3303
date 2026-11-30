#ifndef PLOTTER_H
#define PLOTTER_H

#include <QWidget>

class Plotter : public QWidget
{
  Q_OBJECT
private:
  float a, freq, teta;
    int back[3];
    float veloc;
public:
  explicit Plotter(QWidget *parent = nullptr);
  void paintEvent(QPaintEvent *e);
  void timerEvent(QTimerEvent *e);
  void mousePressEvent(QMouseEvent *e);
  void mouseMoveEvent(QMouseEvent *e);
  void mudaCor(int cor[]);

public slots:
  void mudaAmplitude(int amp);
  void mudaVelocidade(int vel);
  void mudaFrequencia(int fre);
signals:
  void mudaX(int);
  void mudaY(int);
};

#endif // PLOTTER_H




