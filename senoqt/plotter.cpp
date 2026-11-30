#include "plotter.h"
#include <QPainter>
#include <QPen>
#include <QBrush>
#include <QColor>
#include <cmath>
#include <QMouseEvent>
#include <QDebug>

Plotter::Plotter(QWidget *parent)
  : QWidget{parent}
{
  a=1.0, freq=4, teta=0;
  veloc = 0;
  startTimer(50); // tempo em milisegundos
  // para rastrear o mouse o tempo inteiro
  setMouseTracking(true);
  back[0] = 255; back[1]= 255; back[2] = 200;
}

void Plotter::paintEvent(QPaintEvent *e)
{
  QPainter painter(this);
  QPen pen;
  QBrush brush;

  pen.setColor(QColor(0,0,255)); //(r,g,b)
  pen.setWidth(2);

  brush.setColor(QColor(back[0], back[1], back[2]));
  brush.setStyle(Qt::SolidPattern);

  painter.setPen(pen);
  painter.setBrush(brush);

  // contorno da janela com preenchimento
  painter.drawRect(0,0,width(), height());

  // eixo x
  painter.drawLine(0, height()/2, width(), height()/2);

  // seno
  float x1, y1, x2, y2;

  x1 = 0;
  y1 = height()/2;

  // muda a cor do tracado do seno
  pen.setColor(QColor(255,0,0));
  pen.setWidth(1);
  painter.setPen(pen);

  for(int i=1; i<width(); i++){
    x2 = i;
    y2 = a * sin (2 * M_PI * freq * i/width() + teta);
    y2 = height()/2 - y2 * height()/2;
    painter.drawLine(x1, y1, x2, y2);
    x1 = x2;
    y1 = y2;
  }
}

void Plotter::timerEvent(QTimerEvent *e){
  teta = teta + veloc;
  repaint();
}

void Plotter::mousePressEvent(QMouseEvent *e){
 // qDebug() << "pressionou:" << e->pos().x() << e->pos().y();
  emit mudaX(e->pos().x());
  emit mudaY(e->pos().y());
}

void Plotter::mouseMoveEvent(QMouseEvent *e)
{
  emit mudaX(e->pos().x());
  emit mudaY(e->pos().y());
}

void Plotter::mudaCor(int cor[]){
  back[0] = cor[0];
  back[1] = cor[1];
  back[2] = cor[2];
  repaint();
}

void Plotter::mudaAmplitude(int amp){
  a = amp/100.0;
  repaint();
}

void Plotter::mudaVelocidade(int vel){
  veloc = vel/100.0;
}

void Plotter::mudaFrequencia(int fre)
{
  freq = fre;
  repaint();
}







