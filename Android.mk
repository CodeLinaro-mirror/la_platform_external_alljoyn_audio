LOCAL_PATH := $(call my-dir)

ALLJOYN_AUDIO_C_INCLUDES := \
	external/alljoyn/common/inc \
	external/alljoyn/alljoyn_core/inc \
	external/alljoyn/alljoyn_core/autogen \
	external/alljoyn/about_config/cpp/inc \
	external/alljoyn/audio/inc

ALLJOYN_AUDIO_SRC_FILES := \
	src/AudioCodec.cc \
	src/AudioSinkObject.cc \
	src/ImageSinkObject.cc \
	src/MetadataSinkObject.cc \
	src/PortObject.cc \
	src/RawCodec.cc \
	src/SinkPlayer.cc \
	src/SinkSearcher.cc \
	src/StreamObject.cc \
	src/WavDataSource.cc \
	src/android/AndroidDevice.cc

# Rules to build liballjoyn_audio static library
#==============================================================================
include $(CLEAR_VARS)

LOCAL_CPP_EXTENSION := .cc

LOCAL_SDK_VERSION := 9
LOCAL_NDK_STL_VARIANT := gnustl_static

LOCAL_CFLAGS += \
	-DQCC_CPU_ARM \
	-DQCC_OS_ANDROID \
	-DQCC_OS_GROUP_POSIX \
	-D_GLIBCXX_PERMIT_BACKWARD_HASH

LOCAL_C_INCLUDES := $(ALLJOYN_AUDIO_C_INCLUDES)

LOCAL_SRC_FILES := $(ALLJOYN_AUDIO_SRC_FILES)

LOCAL_PRELINK_MODULE := false

LOCAL_REQUIRED_MODULES := \
	external/alljoyn/alljoyn_core/liballjoyn

LOCAL_MODULE_TAGS := optional

LOCAL_MODULE := liballjoyn_audio_static

include $(BUILD_STATIC_LIBRARY)

# Rules to build libAllJoynAudioSink.so
#==============================================================================
include $(CLEAR_VARS)

LOCAL_CPP_EXTENSION := .cc 

LOCAL_SDK_VERSION := 9
LOCAL_NDK_STL_VARIANT := gnustl_static

LOCAL_CFLAGS := \
    -Wno-psabi \
	-Wno-write-strings \
	-DANDROID_NDK \
	-DTARGET_ANDROID \
	-DLINUX \
	-DQCC_OS_GROUP_POSIX \
	-DQCC_OS_ANDROID \
	-DQCC_CPU_ARM \
	-DANDROID

LOCAL_C_INCLUDES := \
	external/alljoyn/audio/samples/android/Sink/jni \
	external/alljoyn/audio/inc \
	external/alljoyn/about_config/cpp/inc \
	external/alljoyn/alljoyn_core/autogen \
	external/alljoyn/alljoyn_core/autogen/alljoyn \
	external/alljoyn/alljoyn_core/inc \
	external/alljoyn/alljoyn_core/inc/alljoyn \
	external/alljoyn/common/inc \
	external/alljoyn/common/inc/qcc \
	external/openssl/include

LOCAL_SRC_FILES := \
	samples/android/Sink/jni/AndroidJNIBridge.cc \
	samples/android/Sink/jni/MyAllJoynListeners.cc \
	samples/android/Sink/jni/MyAllJoynCode.cc

LOCAL_STATIC_LIBRARIES := \
    liballjoyn_audio_static \
    liballjoyn_about_static

LOCAL_SHARED_LIBRARIES := \
	liballjoyn \
	libcrypto \
	libssl \
	liblog \
    libOpenSLES

LOCAL_REQUIRED_MODULES := \
	external/alljoyn/alljoyn_core/liballjoyn_audio \
	external/alljoyn/alljoyn_core/liballjoyn_about \
	external/alljoyn/alljoyn_core/liballjoyn \
	external/openssl/crypto/libcrypto \
	external/openssl/ssl/libssl

LOCAL_MODULE_TAGS := optional
LOCAL_MODULE := libAllJoynAudioSink

LOCAL_ARM_MODE := arm

include $(BUILD_SHARED_LIBRARY)

# Build background AudioSink apk
#==============================================================================
include $(CLEAR_VARS)
LOCAL_PATH := $(LOCAL_PATH)/samples/android/Sink
LOCAL_MODULE_TAGS := optional

LOCAL_SRC_FILES := $(call all-java-files-under, src)                              

LOCAL_PACKAGE_NAME := IoEAudioSink                                                                       

LOCAL_CERTIFICATE := platform

LOCAL_JNI_SHARED_LIBRARIES := libAllJoynAudioSink

include $(BUILD_PACKAGE)
