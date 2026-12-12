# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

POSTGRES_COMPAT=( {14..18} )
POSTGRES_USEDEP="server(+)"

inherit flag-o-matic postgres-multi toolchain-funcs

DESCRIPTION="A powerful, scalable, MonogDB-compatible open-source database"
HOMEPAGE="https://documentdb.io/"
MY_PV=$(ver_rs 2- -)
SRC_URI="https://github.com/documentdb/documentdb/archive/refs/tags/v${MY_PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/documentdb-${MY_PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="${POSTGRES_DEP}"
RDEPEND="
	${DEPEND}
	dev-db/postgis
	dev-db/pgvector
	dev-db/pgcron
"
BDEPEND="
	virtual/pkgconfig
	dev-libs/libbson
	dev-libs/dfpmath
"

src_prepare() {
	postgres-multi_src_prepare
	postgres-multi_foreach eapply "${FILESDIR}"/libbson.patch
}

src_compile() {
	postgres-multi_foreach emake \
		CC="$(tc-getCC)" \
		CXX="$(tc-getCXX)" \
		PG_CFLAGS="-Wno-error=clobbered" \
		CXXFLAGS="-fPIC -Wno-error=clobbered" \
		LDFLAGS="-fPIC" \
		LDFLAGS+="-lbid" \
		PGCONFIG="${PG_CONFIG}" \
		PREFIX="${EPREFIX}/usr"
}

src_install() {
	postgres-multi_foreach emake \
		DESTDIR="${D}" \
		PG_CONFIG="${PG_CONFIG}" \
		install
}
