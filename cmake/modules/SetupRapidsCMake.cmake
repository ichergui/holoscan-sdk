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

# Note: The MatX library requires rapids-cmake version 24.12, which has a minimum CMake version
# requirement of 3.26.4 (see https://github.com/rapidsai/rapids-cmake/pull/627).

set(CPM_DOWNLOAD_VERSION 0.40.2)
set(CPM_DOWNLOAD_LOCATION "${CPM_SOURCE_CACHE}/cpm/CPM_${CPM_DOWNLOAD_VERSION}.cmake")
message(STATUS "CPM download location: ${CPM_DOWNLOAD_LOCATION}")

if(NOT EXISTS "${RAPIDS_CMAKE_DIR}/RAPIDS.cmake")
  message(FATAL_ERROR "Required RAPIDS.cmake does not exist!")
endif()

set(rapids-cmake_POPULATED "TRUE")
if(NOT rapids-cmake-version)
  set(rapids-cmake-version "25.10")
endif()
if(NOT rapids-cmake-branch)
  set(rapids-cmake-branch "branch-25.10")
endif()
set(rapids-cmake-dir "${RAPIDS_CMAKE_DIR}/rapids-cmake")
message(STATUS "Rapids cmake DIR: ${rapids-cmake-dir}")
list(APPEND CMAKE_MODULE_PATH "${rapids-cmake-dir}")
include("${RAPIDS_CMAKE_DIR}/RAPIDS.cmake")

include(rapids-cmake)
include(rapids-cpm)
include(rapids-cuda)
include(rapids-export)
include(rapids-find)
