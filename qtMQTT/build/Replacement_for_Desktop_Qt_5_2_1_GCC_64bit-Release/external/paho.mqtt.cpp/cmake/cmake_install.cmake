# Install script for directory: /home/ambj/Dropbox/esp/qtMQTT/external/paho.mqtt.cpp/cmake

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
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp/PahoMqttCppTargets.cmake")
    file(DIFFERENT _cmake_export_file_changed FILES
         "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp/PahoMqttCppTargets.cmake"
         "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/CMakeFiles/Export/2f8db2002028628991436abbf2d5035d/PahoMqttCppTargets.cmake")
    if(_cmake_export_file_changed)
      file(GLOB _cmake_old_config_files "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp/PahoMqttCppTargets-*.cmake")
      if(_cmake_old_config_files)
        string(REPLACE ";" ", " _cmake_old_config_files_text "${_cmake_old_config_files}")
        message(STATUS "Old export file \"$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp/PahoMqttCppTargets.cmake\" will be replaced.  Removing files [${_cmake_old_config_files_text}].")
        unset(_cmake_old_config_files_text)
        file(REMOVE ${_cmake_old_config_files})
      endif()
      unset(_cmake_old_config_files)
    endif()
    unset(_cmake_export_file_changed)
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp" TYPE FILE FILES "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/CMakeFiles/Export/2f8db2002028628991436abbf2d5035d/PahoMqttCppTargets.cmake")
  if(CMAKE_INSTALL_CONFIG_NAME MATCHES "^([Rr][Ee][Ll][Ee][Aa][Ss][Ee])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp" TYPE FILE FILES "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/CMakeFiles/Export/2f8db2002028628991436abbf2d5035d/PahoMqttCppTargets-release.cmake")
  endif()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/PahoMqttCpp" TYPE FILE FILES
    "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/PahoMqttCppConfig.cmake"
    "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/PahoMqttCppConfigVersion.cmake"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/ambj/Dropbox/esp/qtMQTT/build/Replacement_for_Desktop_Qt_5_2_1_GCC_64bit-Release/external/paho.mqtt.cpp/cmake/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
