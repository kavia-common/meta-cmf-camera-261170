SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/rdkc/thumbnail/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=thumbnail"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/thumbnail;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=thumbnail"

SRC_URI_remove = "file://thumbnail.patch"
SRC_URI += "file://thumbnail.patch;apply=no"

# we need to patch to code for RPi camera
do_rpi_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/thumbnail.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_compile
