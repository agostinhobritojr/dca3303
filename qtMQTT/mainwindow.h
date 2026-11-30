#ifndef MAINWINDOW_H
#define MAINWINDOW_H
#include "mqttclient.h"

#include <QMainWindow>
#include <QThread>

QT_BEGIN_NAMESPACE
namespace Ui {
class MainWindow;
}
QT_END_NAMESPACE

class MainWindow : public QMainWindow{
    Q_OBJECT

public:
    explicit MainWindow(QWidget *parent = nullptr);
    ~MainWindow() override;

public slots:
    void connected();
    void newMessage(const QString& topic,
                    const QString& message);

signals:
    void requestConnect(const QString& host);

    void requestPublish(
        const QString& topic,
        const QString& message
        );

    void requestDisconnect();
private:
    Ui::MainWindow *ui;

    QThread* mqttThread = nullptr;
    MqttClient* mqttClient = nullptr;
};
#endif // MAINWINDOW_H
