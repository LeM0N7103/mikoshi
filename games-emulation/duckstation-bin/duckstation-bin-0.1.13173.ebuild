# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Fast Sony PlayStation (PSX) emulator (official AppImage)"
HOMEPAGE="https://www.duckstation.org/ https://github.com/stenzek/duckstation"
# "latest" is a rolling URL: the Manifest pins the build that matches PV
SRC_URI="https://github.com/stenzek/duckstation/releases/download/latest/DuckStation-x64.AppImage
	-> ${P}-x64.AppImage"
S="${WORKDIR}"

LICENSE="CC-BY-NC-ND-4.0"
SLOT="0"
KEYWORDS="-* ~amd64"
# strip would destroy the data appended to the AppImage
RESTRICT="bindist mirror strip"

RDEPEND="
	dev-libs/gmp
	dev-libs/libgpg-error
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/libglvnd[X]
	sys-fs/e2fsprogs
	sys-fs/fuse:3
	x11-libs/libdrm
	x11-libs/libICE
	x11-libs/libSM
	x11-libs/libX11
	x11-libs/libxcb
"

QA_PREBUILT="opt/duckstation/*"

src_unpack() {
	cp "${DISTDIR}/${A}" DuckStation.AppImage || die
	chmod +x DuckStation.AppImage || die
	# Only pull out the menu entry and icon; the AppImage is installed as is
	local path
	for path in 'usr/share/applications/*' 'usr/share/icons/hicolor/512x512/apps/*'; do
		./DuckStation.AppImage --appimage-extract "${path}" >/dev/null || die
	done
}

src_install() {
	local share=squashfs-root/usr/share

	exeinto /opt/duckstation
	doexe DuckStation.AppImage
	dosym -r /opt/duckstation/DuckStation.AppImage /usr/bin/duckstation-qt

	domenu "${share}"/applications/org.duckstation.DuckStation.desktop
	doicon -s 512 "${share}"/icons/hicolor/512x512/apps/org.duckstation.DuckStation.png
}
