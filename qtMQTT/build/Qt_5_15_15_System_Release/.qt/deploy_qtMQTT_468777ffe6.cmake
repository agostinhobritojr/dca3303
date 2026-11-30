include("/home/ambj/Dropbox/esp/qtMQTT/build/Qt_5_15_15_System_Release/.qt/QtDeploySupport.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/qtMQTT-plugins.cmake" OPTIONAL)
set(__QT_DEPLOY_I18N_CATALOGS "qtbase")

qt6_deploy_runtime_dependencies(
    EXECUTABLE "/home/ambj/Dropbox/esp/qtMQTT/build/Qt_5_15_15_System_Release/qtMQTT"
    GENERATE_QT_CONF
)
