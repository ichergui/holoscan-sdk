# SPDX-FileCopyrightText: Copyright (c) 2022-2025 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: Apache-2.0
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

include(FetchContent)
include(GNUInstallDirs)

find_package(Vulkan REQUIRED)

add_library(imgui_backend STATIC)

target_sources(imgui_backend
  PRIVATE
    ${IMGUI_SOURCE_DIR}/backends/imgui_impl_glfw.cpp
    ${IMGUI_SOURCE_DIR}/backends/imgui_impl_vulkan.cpp
  )

target_include_directories(imgui_backend
  PUBLIC
    ${IMGUI_SOURCE_DIR}
  )

target_compile_definitions(imgui_backend
  PRIVATE
    # prevent the GLFW header from including the OpenGL header
    GLFW_INCLUDE_NONE
  )

target_link_libraries(imgui_backend
  PRIVATE
    Vulkan::Vulkan
    glfw
    holoscan_security_flags
  )

# export the ImGUI installation of Holoviz as a static library
add_library(holoviz_imgui STATIC)
add_library(holoscan::viz::imgui ALIAS holoviz_imgui)

target_sources(holoviz_imgui
  PRIVATE
    ${IMGUI_SOURCE_DIR}/imgui.cpp
    ${IMGUI_SOURCE_DIR}/imgui_draw.cpp
    ${IMGUI_SOURCE_DIR}/imgui_tables.cpp
    ${IMGUI_SOURCE_DIR}/imgui_widgets.cpp
    ${IMGUI_SOURCE_DIR}/misc/cpp/imgui_stdlib.cpp
  )

target_include_directories(holoviz_imgui
  PUBLIC
    $<BUILD_INTERFACE:${IMGUI_SOURCE_DIR}>
  )

set_target_properties(holoviz_imgui
  PROPERTIES POSITION_INDEPENDENT_CODE ON
  EXPORT_NAME viz::imgui
  )
