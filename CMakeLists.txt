cmake_minimum_required(VERSION 3.20)

project(APIWorkbench VERSION 1.0 LANGUAGES CXX)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup()

qt_add_executable(APIWorkbench
    src/main.cpp
)

qt_add_qml_module(APIWorkbench
    URI APIWorkbench
    VERSION 1.0
    QML_FILES
        src/ui/qml/Main.qml
)

target_link_libraries(APIWorkbench PRIVATE
    Qt6::Quick
)