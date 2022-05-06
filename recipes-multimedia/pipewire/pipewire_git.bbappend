
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

LIC_FILES_CHKSUM_remove = " \
    file://LICENSE;md5=e2c0b7d86d04e716a3c4c9ab34260e69 \
    file://COPYING;md5=97be96ca4fab23e9657ffa590b931c1a \
"
LIC_FILES_CHKSUM_append = " \
    file://LICENSE;md5=2158739e172e58dc9ab1bdd2d6ec9c72 \
    file://COPYING;md5=97be96ca4fab23e9657ffa590b931c1a \
"

SRC_URI += "file://pw-capture.c \
     	    file://pw-meson.patch \
	    file://pw-v4l2.patch \
"

SRCREV = "31bf63105749893e5e2c6ae7784e7f27aa0345ad"
PV = "0.3.52"

S = "${WORKDIR}/git"

do_configure_prepend() {
cp ${WORKDIR}/pw-capture.c ${S}/src/examples/
}

LDFLAGS_append_camera = " -latomic"

RDEPENDS_lib${PN} += "gstreamer1.0-${PN}"

FILES_${PN} += "\
    		${sysconfdir}/pipewire/* \
	      "

do_install_append() {
    rm -rf ${D}/${libdir}/pipewire-*/jack
}

FILES_${PN} += "/usr/*"
