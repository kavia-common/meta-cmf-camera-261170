SRC_URI_remove = "git://${RDK_GIT}/rdk/components/cpc/ems/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rms"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/rms;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=rms"

SRC_URI_remove = "file://common.patch"
SRC_URI_remove = "file://thelib.patch"
SRC_URI_remove = "file://rdkcmediaserver.patch"

SRC_URI += "file://common.patch;apply=no"
SRC_URI += "file://thelib.patch;apply=no"
SRC_URI += "file://rdkcmediaserver.patch;apply=no"

DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

# we need to patch to code for RPi camera
do_rpi_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/common.patch
        patch -p1 < ${WORKDIR}/thelib.patch
        patch -p1 < ${WORKDIR}/rdkcmediaserver.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_compile
