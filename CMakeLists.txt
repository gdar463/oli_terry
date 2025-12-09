cmake_minimum_required(VERSION 3.18)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED TRUE)

add_compile_options(-Wall -fsanitize=address,undefined -fno-omit-frame-pointer -g -O1)
add_link_options(-fsanitize=address,undefined)

project(OliTerry VERSION 0.1)

file(GLOB Download_SRC CONFIGURE_DEPENDS "Download/*.h" "Download/*.cpp")
file(GLOB Ois_biglietti_SRC CONFIGURE_DEPENDS "Ois_biglietti/*.h" "Ois_biglietti/*.cpp")

add_executable(Download ${Download_SRC})
set_target_properties(Download PROPERTIES OUTPUT_NAME "download")
add_executable(Ois_biglietti ${Ois_biglietti_SRC})
set_target_properties(Ois_biglietti PROPERTIES OUTPUT_NAME "ois_biglietti")
