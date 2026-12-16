# Copyright 1999-2017 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A multi core friendly rigid body physics and collision detection library"
HOMEPAGE="https://github.com/jrouwe/JoltPhysics"

SRC_URI="https://github.com/jrouwe/JoltPhysics/archive/v${PV}.tar.gz -> ${P}.tar.gz"
LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64 x86"
IUSE="debug"

DEPEND="
	"

RDEPEND="
	$DEPEND
	"

S="${WORKDIR}/JoltPhysics-${PV}/Build"

src_configure() {
	local mycmakeargs=(
		-DGENERATE_DEBUG_SYMBOLS=$(usex debug)
		-DJPH_BUILD_SHARED_LIBS=ON
		-DJPH_USE_DX12=OFF
		-DJPH_USE_VK=OFF
	)

	cmake_src_configure
}
