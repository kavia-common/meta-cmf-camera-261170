SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/camera-hal/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git;name=camera-hal"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/camera-hal;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git;name=camera-hal"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/streamerhal/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/streamer;name=camera-halstreamer"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/streamerhal;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/streamer;name=camera-halstreamer"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sensorhal/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/sensor;name=camera-halsensor"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/sensorhal;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/sensor;name=camera-halsensor"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/camera/ledmgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/led;name=camera-halled"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/camera/ledmgr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/led;name=camera-halled"
