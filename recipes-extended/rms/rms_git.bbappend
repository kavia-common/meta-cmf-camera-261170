
S = "${WORKDIR}/git"

DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

DEPENDS_append = "${@oe.utils.conditional("RMS_STREAM_WITH_PIPEWIRE", "1", " pipewire", "", d)}"

TARGET_CFLAGS += "-fpermissive"

TARGET_CFLAGS += " \
    -I${STAGING_INCDIR} \
    -I${STAGING_INCDIR}/spa-0.2 \
    -I${STAGING_INCDIR}/pipewire-0.3 \
    "

do_configure_prepend_rpi() {
${@oe.utils.conditional("RMS_STREAM_WITH_PIPEWIRE", "1", "cp ${WORKDIR}/sources/thelib/pip_rmsframe.h ${S}/sources/thelib/include/api3rdparty/", "", d)}
${@oe.utils.conditional("RMS_STREAM_WITH_PIPEWIRE", "1", "cp ${WORKDIR}/sources/thelib/pip_rmsframe.cpp ${S}/sources/thelib/src/api3rdparty/", "", d)}
}

TARGET_CFLAGS_append_rpi += "${@oe.utils.conditional("RMS_STREAM_WITH_PIPEWIRE", "1", "-DENABLE_RMS_STREAM_WITH_PIPEWIRE", "", d)}"

EXTRA_OECMAKE_append_rpi += "${@oe.utils.conditional("RMS_STREAM_WITH_PIPEWIRE", "1", "-DENABLE_CMK_RMS_STREAM_WITH_PIPEWIRE=1", "", d)}"
