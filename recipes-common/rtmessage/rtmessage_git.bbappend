FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://cmf_rtmessage.patch;apply=no \
           "

# we need to patch to code for cmf_rtmessage
do_cmf_rpi_patches() {
    touch ${S}/patch_applied

    cd ${S}
    if [ ! -e cmf_patch_applied ]; then
        bbnote "Patching CMF rtmessage.patch"
        patch -p1 < ${WORKDIR}/cmf_rtmessage.patch
        touch cmf_patch_applied
    fi
}
addtask cmf_rpi_patches after do_unpack before do_rpi_patches
