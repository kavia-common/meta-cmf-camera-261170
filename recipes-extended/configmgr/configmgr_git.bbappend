SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/rdkc/configMgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=configmgr"
SRC_URI += "${CMF_GIT_ROOT}/rdkc/components/opensource/configMgr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=configmgr"

SRC_URI_remove = "file://configmgr.patch"
SRC_URI += "file://configmgr.patch;apply=no"

# we need to patch to code for RPi camera
do_rpi_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/configmgr.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_compile
