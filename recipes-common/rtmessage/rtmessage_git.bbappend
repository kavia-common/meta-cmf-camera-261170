FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_remove = "git://${RDK_GIT}/rdk/components/opensource/rtmessage;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rtmessage"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/opensource/rtmessage;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=rtmessage"

SRC_URI_remove = "file://rtmessage.patch"
SRC_URI += "file://rtmessage.cmf.patch;apply=no"

# we need to patch to code for RPi camera
do_rpi_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching rtmessage.cmf.patch"
        patch -p1 < ${WORKDIR}/rtmessage.cmf.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_compile
