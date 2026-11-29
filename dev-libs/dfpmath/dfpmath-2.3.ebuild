# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit flag-o-matic toolchain-funcs

DESCRIPTION="Decimal floating point math lib"
HOMEPAGE="https://github.com/xmake-mirror/IntelRDFPMathLib"
SRC_URI="https://github.com/xmake-mirror/IntelRDFPMathLib/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/IntelRDFPMathLib-${PV}"

LICENSE="intel-eula"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=""
RDEPEND="${DEPEND}"
BDEPEND=""

src_prepare() {
	default
	mkdir "${WORKDIR}/lib" || die
	touch "${WORKDIR}/lib/.directory_exists"
}

src_compile() {
	# TODO: cross-building support is going to require patches to makefile.iml_head
	cd LIBRARY && emake \
		CC=gcc \
		CFLAGS=-fPIC \
		CALL_BY_REF=0 \
		GLOBAL_RND=0 \
		GLOBAL_FLAGS=0 \
		UNCHANGED_BINARY_STATUS_FLAGS=0 \
		LIB_DIR="${WORKDIR}/lib"
}

src_install() {
	default
	doheader LIBRARY/src/bid_conf.h
	dolib.a  LIBRARY/libbid.a
}
