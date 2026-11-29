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

src_compile() {
	# TODO: cross-building support is going to require patches to makefile.iml_head
	cd LIBRARY && emake \
		CC=gcc \
		CFLAGS=-fPIC \
		CXXFLAGS=-fPIC \
		LDFLAGS=-fPIC \
		CFLAGS_OPT="-O2 -fPIC" \
		CALL_BY_REF=0 \
		GLOBAL_RND=0 \
		GLOBAL_FLAGS=0 \
		UNCHANGED_BINARY_STATUS_FLAGS=0 \
		A=a
}

src_install() {
	default
	doheader LIBRARY/src/bid_b2d.h
	doheader LIBRARY/src/bid_conf.h
	doheader LIBRARY/src/bid_div_macros.h
	doheader LIBRARY/src/bid_functions.h
	doheader LIBRARY/src/bid_gcc_intrinsics.h
	doheader LIBRARY/src/bid_inline_add.h
	doheader LIBRARY/src/bid_internal.h
	doheader LIBRARY/src/bid_sqrt_macros.h
	doheader LIBRARY/src/bid_strtod.h
	doheader LIBRARY/src/bid_trans.h
	doheader LIBRARY/src/bid_wrap_names.h
	dolib.a  LIBRARY/libbid.a
}
