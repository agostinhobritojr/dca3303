cmake_minimum_required(VERSION 3.19)
project(qtMQTT LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Widgets)

qt_standard_project_setup()

qt_add_executable(qtMQTT
    WIN32 MACOSX_BUNDLE
    main.cpp
    mainwindow.cpp
    mainwindow.h
    mainwindow.ui
    mqttclient.cpp
    mqttclient.h
)

target_link_libraries(qtMQTT
    PRIVATE
    Qt::Core
    Qt::Widgets
    PahoMqttCpp::paho-mqttpp3
    paho-mqtt3as
)

# Compilar as bibliotecas Paho C e C++
set(PAHO_WITH_MQTT_C ON CACHE BOOL "" FORCE)
set(PAHO_WITH_SSL ON CACHE BOOL "" FORCE)

# Biblioteca compartilhada Paho C++
set(PAHO_BUILD_SHARED ON CACHE BOOL "" FORCE)
set(PAHO_BUILD_STATIC OFF CACHE BOOL "" FORCE)

# Desabilitar exemplos e testes da biblioteca
set(PAHO_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(PAHO_BUILD_SAMPLES OFF CACHE BOOL "" FORCE)
set(PAHO_BUILD_TESTS OFF CACHE BOOL "" FORCE)


# Adicionar a biblioteca ao projeto
add_subdirectory(external/paho.mqtt.cpp)

install(TARGETS qtMQTT
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

configure_file(
    "${CMAKE_CURRENT_SOURCE_DIR}/certs/mosquitto.org.crt"
    "${CMAKE_CURRENT_BINARY_DIR}/mosquitto.org.crt"
    COPYONLY
)

qt_generate_deploy_app_script(
    TARGET qtMQTT
    OUTPUT_SCRIPT deploy_script
    NO_UNSUPPORTED_PLATFORM_ERROR
)
install(SCRIPT ${deploy_script})
