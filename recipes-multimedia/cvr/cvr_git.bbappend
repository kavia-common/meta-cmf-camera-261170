
S = "${WORKDIR}/git"

DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base telemetry"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

LDFLAGS += "-ltelemetry_msgsender"

DEPENDS_append = "${@oe.utils.conditional("ENABLE_PIPEWIRE", "1", " pwstream", "", d)}"

TARGET_CFLAGS_append_rpi += "${@oe.utils.conditional("ENABLE_PIPEWIRE", "1", "-DENABLE_PIPEWIRE", "", d)}"

EXTRA_OECMAKE_append_rpi += "${@oe.utils.conditional("ENABLE_PIPEWIRE", "1", "-DENABLE_CMK_PIPEWIRE=1", "", d)}"

TARGET_CFLAGS += " \
    -I${STAGING_INCDIR} \
    -I${STAGING_INCDIR}/spa-0.2 \
    -I${STAGING_INCDIR}/pipewire-0.3 \
    "

