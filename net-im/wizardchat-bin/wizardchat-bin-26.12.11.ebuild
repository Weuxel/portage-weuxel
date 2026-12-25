# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Simple, secure, magical Matrix client"
HOMEPAGE="https://wizardchat.org/"
SRC_URI="https://gitlab.com/api/v4/projects/wizardchat%2Fwizardchat/packages/generic/wizardchat-desktop/v${PV}/wizardchat-${PV}-linux-x86_64.tar.gz"

S="${WORKDIR}"

LICENSE="AGPL-3.0-only"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"

RDEPEND="
    app-accessibility/at-spi2-core
    dev-libs/libayatana-appindicator
    dev-libs/nss
    media-libs/alsa-lib
    media-libs/mesa
    media-video/pipewire
    net-print/cups
    x11-libs/gtk+:3
    x11-libs/libxkbcommon[X]
"

BDEPEND=""

QA_PREBUILT="
    usr/bin/*
    usr/lib/*
"

src_install() {
    dodir /usr
    cp -a "${S}/bin" "${S}/lib" "${S}/share" "${ED}/usr/" || die

    insinto "/usr/share/licenses/${PF}"
    doins "${S}/share/licenses/org.wizardchat.WizardChat/LICENSE"
}
