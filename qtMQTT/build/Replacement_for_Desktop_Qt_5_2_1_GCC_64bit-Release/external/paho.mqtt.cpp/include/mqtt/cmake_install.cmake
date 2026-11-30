# Install script for directory: /home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/tmp")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/mqtt" TYPE FILE FILES
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/async_client.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/buffer_ref.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/buffer_view.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/callback.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/client.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/connect_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/create_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/delivery_token.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/disconnect_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/event.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/exception.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/export.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/iaction_listener.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/iasync_client.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/iclient_persistence.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/message.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/platform.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/properties.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/reason_code.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/response_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/server_response.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/ssl_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/string_collection.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/subscribe_options.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/thread_queue.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/token.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/topic_matcher.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/topic.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/types.h"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/include/mqtt/will_options.h"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/include/mqtt/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
