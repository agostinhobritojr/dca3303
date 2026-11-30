#include "mainwindow.h"
#include "ui_mainwindow.h"

#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonParseError>

const QString TOPIC{"dca3303-ufrn/esp32-01/sensor_data"};

MainWindow::MainWindow(QWidget* parent)
    : QMainWindow(parent), ui(new Ui::MainWindow) {
    ui->setupUi(this);

    mqttThread = new QThread(this);

    // Cria o cliente MQTT sem parent
    mqttClient = new MqttClient();

    // Transfere o objeto para a thread MQTT
    mqttClient->moveToThread(mqttThread);

    // Conecta os comandos da interface aos slots MQTT
    connect(this, &MainWindow::requestConnect, mqttClient,
            &MqttClient::connectToBroker);

    connect(this, &MainWindow::requestPublish, mqttClient, &MqttClient::publish);

    connect(this, &MainWindow::requestDisconnect, mqttClient,
            &MqttClient::disconnectFromBroker);

    // Recebe eventos do cliente MQTT
    connect(mqttClient, &MqttClient::mqttConnected, this,
            []() { qDebug() << "Interface: MQTT conectado"; });

    connect(mqttClient, SIGNAL(messageReceived(const QString&, const QString&)), this,
            SLOT(newMessage(QString,QString)));

    connect(mqttClient, &MqttClient::errorOccurred, this,
            [](const QString& error) { qDebug() << "Erro MQTT:" << error; });

    // Libera o objeto quando a thread terminar
    connect(mqttThread, &QThread::finished, mqttClient, &QObject::deleteLater);

    // Inicia a thread
    mqttThread->start();

    /* mqtt.connectToBroker("tcp://test.mosquitto.org:1883");

   connect(&mqtt, SIGNAL(mqttConnected()),
           this, SLOT(connected()));

   connect(&mqtt, SIGNAL(messageReceived(QString,QString)),
           this, SLOT(newMessage(QString,QString)));
*/
    emit requestConnect("test.mosquitto.org");
}

MainWindow::~MainWindow() {
    if (mqttThread && mqttThread->isRunning()) {
        // Solicita desconexao do broker
        emit requestDisconnect();

        // Aguarda a execucao do slot de desconexao
        // antes de encerrar a thread.
        QMetaObject::invokeMethod(mqttClient, "disconnectFromBroker",
                                  Qt::BlockingQueuedConnection);

        mqttThread->quit();

        mqttThread->wait();
    }
    delete ui;
}

void MainWindow::connected() {
    qDebug() << "cliente MQTT conectado";
    try {
        qDebug() << "Assinando topico: " << TOPIC << "\n";
        // mqttClient->subscribe(TOPIC, 1);
    } catch (const mqtt::exception& e) {
        std::cerr << "Erro ao assinar topico: " << e.what() << '\n';
    }
}

void MainWindow::newMessage(const QString& topic, const QString& message) {    
    qDebug() << "Interface: " << topic;
    qDebug() << "Interface: " << message;

    QJsonParseError parseError;

    QJsonDocument doc = QJsonDocument::fromJson(message.toUtf8(), &parseError);

    if (parseError.error != QJsonParseError::NoError) {
        qDebug() << "Erro JSON:" << parseError.errorString();
        return;
    }

    if (!doc.isObject()) {
        qDebug() << "Mensagem JSON invalida.";
        return;
    }

    QJsonObject obj = doc.object();

    QString device = obj["device"].toString();

    double temperature =
        obj["temperature"].toDouble();

    int luminosityRaw =
        obj["luminosity_raw"].toInt();

    int luminosityPercent =
        obj["luminosity_percent"].toInt();

    QString timestamp =
        obj["timestamp"].toString();

    qDebug() << "Dispositivo:" << device;
    qDebug() << "Temperatura:" << temperature;
    qDebug() << "Luminosidade bruta:" << luminosityRaw;
    qDebug() << "Luminosidade:" << luminosityPercent << "%";
    qDebug() << "Timestamp:" << timestamp;

    ui->textEdit->append(
        QString("[%1] %2 | Temperatura: %3 °C | Luminosidade: %4%")
            .arg(timestamp)
            .arg(device)
            .arg(temperature, 0, 'f', 2)
            .arg(luminosityPercent)
        );

}
