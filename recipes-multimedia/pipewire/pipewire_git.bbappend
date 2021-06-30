
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://pw-capture.c \
     file://pw-meson.patch;apply=no \
"

SRCREV = "68f6c75caed047af32320ab4de0c06457457be54"
PV = "0.3.23"

S = "${WORKDIR}/git"

do_configure_prepend() {
cp ${WORKDIR}/pw-capture.c ${S}/src/examples/
}

LDFLAGS_append_camera = " -latomic"

RDEPENDS_lib${PN} += "gstreamer1.0-${PN}"

do_pipewire_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/pw-meson.patch
        touch patch_applied
    fi
}

addtask pipewire_patches after do_unpack before do_compile

FILES_${PN} += "\
    		${sysconfdir}/pipewire/* \
	      "

do_install_append() {
    rm -rf ${D}/${libdir}/pipewire-*/jack
}

FILES_${PN} += "/usr/*"
