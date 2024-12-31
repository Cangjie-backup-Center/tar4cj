# the minimum version of CMake.
cmake_minimum_required(VERSION 3.13.0)
set(can_use_assembler TRUE)
enable_language(ASM)
IF("${OHOS_ARCH}" STREQUAL "arm64-v8a")
 SET(ASM_OPTIONS "-x assembler-with-cpp")
 SET(CMAKE_ASM_FLAGS "${CFLAGS} ${ASM_OPTIONS} -march=armv8+crypto -D__OHOS__")
ENDIF()

IF("${OHOS_ARCH}" STREQUAL "arm64-v8a")
    set(THIRD_PARTY_DIR "arm64-v8a")
ELSEIF("${OHOS_ARCH}" STREQUAL "x86_64")
    set(THIRD_PARTY_DIR "x86_64")
ELSE()
    set(THIRD_PARTY_DIR "x86_64")
ENDIF()

set(TAGET_BOUNDSCHECK_SRC_PATH ${CMAKE_CURRENT_SOURCE_DIR}/${THIRD_PARTY_DIR}/boundscheck/src)
add_library(boundscheck
            SHARED
            ${TAGET_BOUNDSCHECK_SRC_PATH}/memcpy_s.c
            ${TAGET_BOUNDSCHECK_SRC_PATH}/memset_s.c
            ${TAGET_BOUNDSCHECK_SRC_PATH}/strcpy_s.c
            ${TAGET_BOUNDSCHECK_SRC_PATH}/securecutil.c)

include_directories(${TAGET_BOUNDSCHECK_SRC_PATH}
                    ${CMAKE_CURRENT_SOURCE_DIR}/${THIRD_PARTY_DIR}/boundscheck/include
                    )

target_link_libraries(boundscheck)

project(ctar)

add_library(ctar SHARED ${CMAKE_CURRENT_SOURCE_DIR}/${THIRD_PARTY_DIR}/ctar/tar.cpp )

target_link_libraries(ctar PUBLIC libace_napi.z.so libhilog_ndk.z.so -s libc++.a)
target_link_libraries(ctar PUBLIC boundscheck)
target_include_directories(ctar PUBLIC ${NATIVERENDER_ROOT_PATH}
                                       ${NATIVERENDER_ROOT_PATH}/${THIRD_PARTY_DIR}/ctar
                                       )

