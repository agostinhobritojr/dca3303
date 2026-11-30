include("/home/ambj/Dropbox/esp/qtMQTT/build/Desktop_Qt_6_12_0_Release/.qt/QtDeploySupport.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/qtMQTT-plugins.cmake" OPTIONAL)
set(__QT_DEPLOY_I18N_CATALOGS "qtbase")

qt6_deploy_runtime_dependencies(
    EXECUTABLE "/home/ambj/Dropbox/esp/qtMQTT/build/Desktop_Qt_6_12_0_Release/qtMQTT"
    GENERATE_QT_CONF
)
