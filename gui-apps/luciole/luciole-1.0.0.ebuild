# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson xdg

DESCRIPTION="A smooth, native Wayland file manager"
HOMEPAGE="https://github.com/noctalia-dev/luciole"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/noctalia-dev/luciole.git"
else
	SRC_URI="https://github.com/noctalia-dev/luciole/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="MIT"
SLOT="0"
IUSE="7zip ffmpeg pdf portal"

# Tests exercise ffmpeg, poppler and 7zip paths; skip them for a simple overlay package
RESTRICT="test"

DEPEND="
	app-arch/libarchive
	app-arch/xz-utils
	dev-cpp/nlohmann_json
	dev-cpp/tomlplusplus
	dev-libs/glib:2
	dev-libs/libxml2
	dev-libs/stb
	dev-libs/wayland
	dev-libs/wayland-protocols
	gnome-base/librsvg:2
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz
	media-libs/libglvnd
	media-libs/libpng
	net-misc/curl
	sys-apps/acl
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/libxkbcommon
	x11-libs/pango
"
RDEPEND="
	${DEPEND}
	gnome-base/dconf
	gnome-base/gsettings-desktop-schemas
	gnome-base/gvfs
	x11-misc/shared-mime-info
	x11-themes/adwaita-icon-theme
	x11-themes/hicolor-icon-theme
	7zip? ( app-arch/7zip )
	ffmpeg? (
		media-video/ffmpeg
		media-video/ffmpegthumbnailer
	)
	pdf? ( app-text/poppler )
	portal? ( sys-apps/xdg-desktop-portal )
"
BDEPEND="
	dev-util/wayland-scanner
	virtual/pkgconfig
"
