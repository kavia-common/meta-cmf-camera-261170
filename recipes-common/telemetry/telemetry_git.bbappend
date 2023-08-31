FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

DEPENDS_remove = "webconfig-framework"
CFLAGS_remove = "-DFEATURE_SUPPORT_WEBCONFIG"

CFLAGS += " -Wno-implicit-function-declaration "

SRC_URI += "file://0001-Remove-lwebconfig_framework-LDFLAGS.patch;apply=no"

# we need to patch to code for telemetry
do_camera_telemetry_patches() {
    cd ${S}
    if [ ! -e camera_patch_applied ]; then
        bbnote "Patching 0001-Remove-lwebconfig_framework-LDFLAGS.patch"
        patch -p1 < ${WORKDIR}/0001-Remove-lwebconfig_framework-LDFLAGS.patch
        touch camera_patch_applied
    fi
}
addtask camera_telemetry_patches after do_unpack before do_configure
