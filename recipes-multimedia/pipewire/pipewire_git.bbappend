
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
	    file://pw.patch \
"
DEPENDS = "libsdl2 libopus libdrm dbus libsndfile1"

PACKAGECONFIG ??= "libcamera"

PACKAGECONFIG[libcamera] = "-Dlibcamera=true,-Dlibcamera=false,libcamera"

SRCREV = "b0853ad34a2b08d873391a93973c4275a7c31f88"
PV = "0.3.63"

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
