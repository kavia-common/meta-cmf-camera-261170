
SRCREV = "68f6c75caed047af32320ab4de0c06457457be54"
PV = "0.3.23"

LDFLAGS_append_camera = " -latomic"

RDEPENDS_lib${PN} += "gstreamer1.0-${PN}"

FILES_${PN} += "\
    		${sysconfdir}/pipewire/* \
	      "

do_install_append() {
    rm -rf ${D}/${libdir}/pipewire-*/jack
}

FILES_${PN} += "/usr/*"
