#ifndef MQTTCLIENT_H
#define MQTTCLIENT_H

#include <mqtt/async_client.h>

#include <QObject>
#include <QString>
#include <QThread>
#include <memory>

class MqttClient : public QObject, public virtual mqtt::callback {
  Q_OBJECT

 public:
  explicit MqttClient(QObject* parent = nullptr);
  ~MqttClient();

 public slots:

  void connectToBroker(const QString& host);
  void publish(const QString& topic, const QString& message);
  void disconnectFromBroker();

 signals:

  void mqttConnected();

  void mqttDisconnected();

  void messageReceived(const QString& topic, const QString& message);

  void errorOccurred(const QString& error);

 public:
  // Callbacks da biblioteca Paho

  void connected(const std::string& cause) override;

  void connection_lost(const std::string& cause) override;

  void message_arrived(mqtt::const_message_ptr msg) override;

 private:
  std::unique_ptr<mqtt::async_client> client;
};

#endif