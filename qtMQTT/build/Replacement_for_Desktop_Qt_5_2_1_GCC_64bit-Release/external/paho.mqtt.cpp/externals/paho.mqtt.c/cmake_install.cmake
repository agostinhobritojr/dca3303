# Install script for directory: /home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c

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
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/doc/qtMQTT/samples" TYPE FILE FILES
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTAsync_publish.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTAsync_publish_time.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTAsync_subscribe.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTClient_publish.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTClient_publish_async.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/MQTTClient_subscribe.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/paho_c_pub.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/paho_c_sub.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/paho_cs_pub.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/paho_cs_sub.c"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/samples/pubsub_opts.c"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/doc/qtMQTT" TYPE FILE FILES
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/CONTRIBUTING.md"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/epl-v20"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/edl-v10"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/README.md"
    "/home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/externals/paho.mqtt.c/notice.html"
    )
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/externals/paho.mqtt.c/src/cmake_install.cmake")

endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/externals/paho.mqtt.c/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
