# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

POSTGRES_COMPAT=( {14..18} )
POSTGRES_USEDEP="server(+)"

inherit flag-o-matic postgres-multi toolchain-funcs

DESCRIPTION="Job scheduling for PostgreSQL"
HOMEPAGE="https://github.com/citusdata/pg_cron"
SRC_URI="https://github.com/citusdata/pg_cron/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/pg_cron-${PV}"

LICENSE="POSTGRESQL"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="${POSTGRES_DEP}"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_compile() {
	postgres-multi_foreach emake \
		CC="$(tc-getCC)" \
		PGCONFIG="${PG_CONFIG}"
}

pgcron_install() {
	insinto "$("${PG_CONFIG}" --libdir)"
	doins pg_cron.so
}

src_install() {
	postgres-multi_foreach pgcron_install
}
