SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/cvr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=cvr"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/cvr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=cvr"

SRC_URI_remove = "file://cvr_upload.patch"
SRC_URI_remove = "file://cvr_polling.patch"
SRC_URI_remove = "file://cvr_core.patch"
SRC_URI_remove = "file://cvr_kvs.patch"

SRC_URI += "file://cvr_upload.patch;apply=no"
SRC_URI += "file://cvr_polling.patch;apply=no"
SRC_URI += "file://cvr_core.patch;apply=no"
SRC_URI += "file://cvr_kvs.patch;apply=no"

DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

# we need to patch to code for RPi camera
do_rpi_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/cvr_upload.patch
        patch -p1 < ${WORKDIR}/cvr_polling.patch
        patch -p1 < ${WORKDIR}/cvr_core.patch
        patch -p1 < ${WORKDIR}/cvr_kvs.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_compile
