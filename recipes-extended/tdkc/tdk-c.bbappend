SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/rdkc/tdkc/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git;name=tdkc"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/tools/tdkc;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git;name=tdkc"

inherit coverity
