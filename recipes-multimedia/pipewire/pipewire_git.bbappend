
SRCREV = "22d563720a7f6ba7bdf59950f8c14488d80dfa95"
PV = "0.3.22"

LDFLAGS_append_camera = " -latomic"

do_install_append() {
    rm -rf ${D}/${libdir}/pipewire-*/jack
}

