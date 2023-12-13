SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/camera-apps/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=camera-apps"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/camera-apps;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=camera-apps"

SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/camera-apps/configs/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/config;name=config"
