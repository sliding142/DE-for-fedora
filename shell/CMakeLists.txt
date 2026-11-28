cmake_minimum_required(VERSION 3.16)
project(dhruva-shell VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(LayerShellQt REQUIRED)

qt_standard_project_setup()

qt_add_executable(dhruva-shell main.cpp)

qt_add_qml_module(dhruva-shell
    URI Dhruva.Shell
    VERSION 1.0
    QML_FILES Main.qml
)

target_link_libraries(dhruva-shell PRIVATE
    Qt6::Quick
    LayerShellQt::Interface
)
