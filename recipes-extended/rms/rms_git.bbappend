DEPENDS += "gstreamer1.0 gstreamer1.0-plugins-base"
RDEPENDS_${PN} += "gstreamer1.0-plugins-base-app"

TARGET_CFLAGS_remove = "-fpermissive"
