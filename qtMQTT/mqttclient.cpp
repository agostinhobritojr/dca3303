#include "mqttclient.h"

#include <QDebug>

MqttClient::MqttClient(QObject* parent) : QObject{parent} {}

MqttClient::~MqttClient() { disconnectFromBroker(); }

void MqttClient::connectToBroker(const QString& host) {
  QString uri = "tcp://" + host + ":1883";

  try {
    client = std::make_unique<mqtt::async_client>(uri.toStdString(),
                                                  "Qt-Paho-Client-DCA3303");

    client->set_callback(*this);

    mqtt::connect_options connOpts;

    connOpts.set_clean_session(true);

    qDebug() << "Iniciando conexao MQTT na thread:" << QThread::currentThread();

    client->connect(connOpts);

  } catch (const mqtt::exception& e) {
    emit errorOccurred(QString::fromStdString(e.what()));
  }
}

void MqttClient::connected(const std::string& cause) {
  Q_UNUSED(cause);

  qDebug() << "MqttClient: MQTT conectado";

  emit mqttConnected();

  try {
    client->subscribe("dca3303-ufrn/esp32-01/sensor_data", 1);

  } catch (const mqtt::exception& e) {
    emit errorOccurred(QString::fromStdString(e.what()));
  }
}

void MqttClient::connection_lost(const std::string& cause) {
  qDebug() << "MQTT desconectado:" << QString::fromStdString(cause);

  emit mqttDisconnected();
}

void MqttClient::message_arrived(mqtt::const_message_ptr msg) {
  QString topic = QString::fromStdString(msg->get_topic());

  QString message = QString::fromStdString(msg->to_string());
  qDebug() << "Mensagem MQTT recebida";
  qDebug() << "Topico:" << topic;
  qDebug() << "Mensagem:" << message;
  emit messageReceived(topic, message);
}

void MqttClient::publish(const QString& topic, const QString& message) {
  if (!client || !client->is_connected()) return;

  try {
    auto msg = mqtt::make_message(topic.toStdString(), message.toStdString());

    msg->set_qos(1);

    client->publish(msg);
  } catch (const mqtt::exception& e) {
    emit errorOccurred(QString::fromStdString(e.what()));
  }
}

void MqttClient::disconnectFromBroker() {
  if (!client) return;

  try {
    if (client->is_connected()) client->disconnect()->wait();

  } catch (const mqtt::exception& e) {
    qDebug() << "Erro ao desconectar:" << QString::fromStdString(e.what());
  }
}