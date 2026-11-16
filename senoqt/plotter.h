#ifndef PLOTTER_H
#define PLOTTER_H

#include <QWidget>

class Plotter : public QWidget
{
  Q_OBJECT
private:
  float a, freq, teta;
    float veloc;
public:
  explicit Plotter(QWidget *parent = nullptr);
  void paintEvent(QPaintEvent *e);
  void timerEvent(QTimerEvent *e);

public slots:
  void mudaAmplitude(int amp);
  void mudaVelocidade(int vel);
signals:
};

#endif // PLOTTER_H
