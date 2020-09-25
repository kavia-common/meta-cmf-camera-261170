SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/cvr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=cvr"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/cvr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=cvr"

DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

