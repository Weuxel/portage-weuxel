# Copyright 2022-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{12..14} )

RUST_MIN_VER="1.83"
CRATES="
        aho-corasick@1.1.3
        anyhow@1.0.104
        arc-swap@1.7.1
        async-trait@0.1.92
        atomic-waker@1.1.2
        base64@0.22.1
        base64@0.23.1
        bitflags@2.9.1
        blake2@0.11.0
        block-buffer@0.10.4
        block-buffer@0.12.1
        bumpalo@3.19.0
        byteorder@1.5.0
        bytes@1.12.1
        cc@1.2.30
        cfg-if@1.0.1
        cfg_aliases@0.2.1
        chacha20@0.10.1
        cmov@0.5.4
        const-oid@0.10.2
        core-foundation-sys@0.8.7
        core-foundation@0.10.1
        core_maths@0.1.1
        cpufeatures@0.2.17
        cpufeatures@0.3.0
        crypto-common@0.1.6
        crypto-common@0.2.2
        ctutils@0.4.2
        curve25519-dalek-derive@0.1.1
        curve25519-dalek@5.0.0
        digest@0.10.7
        digest@0.11.3
        displaydoc@0.2.5
        ed25519-dalek@3.0.0
        ed25519@3.0.0
        either@1.15.0
        equivalent@1.0.2
        fallible-iterator@0.2.0
        fiat-crypto@0.3.0
        fnv@1.0.7
        form_urlencoded@1.2.1
        futures-channel@0.3.34
        futures-core@0.3.34
        futures-executor@0.3.34
        futures-io@0.3.34
        futures-macro@0.3.34
        futures-sink@0.3.34
        futures-task@0.3.34
        futures-test@0.3.34
        futures-util@0.3.34
        futures@0.3.34
        generic-array@0.14.7
        getrandom@0.2.16
        getrandom@0.4.3
        h2@0.4.11
        hashbrown@0.15.4
        headers-core@0.3.0
        headers@0.4.1
        heck@0.5.0
        hex@0.4.3
        hmac@0.13.0
        http-body-util@0.1.5
        http-body@1.0.1
        http@1.5.0
        httparse@1.10.1
        httpdate@1.0.3
        hybrid-array@0.4.10
        hyper-rustls@0.27.7
        hyper-util@0.1.16
        hyper@1.6.0
        icu_collections@2.0.0
        icu_locale@2.0.0
        icu_locale_core@2.0.0
        icu_locale_data@2.0.0
        icu_normalizer@2.0.0
        icu_normalizer_data@2.0.0
        icu_properties@2.0.1
        icu_properties_data@2.0.1
        icu_provider@2.0.0
        icu_segmenter@2.0.1
        icu_segmenter_data@2.0.0
        idna@1.0.3
        idna_adapter@1.2.1
        indexmap@2.10.0
        ipnet@2.11.0
        iri-string@0.7.8
        itertools@0.15.0
        itoa@1.0.15
        js-sys@0.3.105
        lazy_static@1.5.0
        libc@0.2.189
        libm@0.2.15
        libredox@0.1.25
        litemap@0.8.0
        lock_api@0.4.14
        log@0.4.34
        lru-slab@0.1.2
        md-5@0.11.0
        memchr@2.7.5
        mime@0.3.17
        mio@1.2.3
        objc2-core-foundation@0.3.2
        objc2-system-configuration@0.3.2
        once_cell@1.21.4
        openssl-probe@0.1.6
        parking_lot@0.12.5
        parking_lot_core@0.9.12
        percent-encoding@2.3.1
        phf@0.13.1
        phf_shared@0.13.1
        pin-project-internal@1.1.13
        pin-project-lite@0.2.16
        pin-project@1.1.13
        portable-atomic@1.11.1
        postgres-protocol@0.6.12
        postgres-types@0.2.14
        potential_utf@0.1.2
        proc-macro2@1.0.95
        pyo3-build-config@0.29.2
        pyo3-ffi@0.29.2
        pyo3-log@0.13.4
        pyo3-macros-backend@0.29.2
        pyo3-macros@0.29.2
        pyo3@0.29.2
        pythonize@0.29.0
        quinn-proto@0.11.16
        quinn-udp@0.5.13
        quinn@0.11.8
        quote@1.0.40
        r-efi@6.0.0
        rand@0.10.2
        rand_core@0.10.1
        rand_pcg@0.10.2
        redox_syscall@0.5.18
        regex-automata@0.4.16
        regex-syntax@0.8.11
        regex@1.13.1
        reqwest@0.12.28
        ring@0.17.14
        rustc-hash@2.1.1
        rustc_version@0.4.1
        rustls-native-certs@0.8.1
        rustls-pki-types@1.12.0
        rustls-webpki@0.103.16
        rustls@0.23.46
        rustversion@1.0.21
        ryu@1.0.20
        schannel@0.1.27
        scopeguard@1.2.0
        security-framework-sys@2.14.0
        security-framework@3.2.0
        semver@1.0.27
        serde@1.0.229
        serde_core@1.0.229
        serde_derive@1.0.229
        serde_json@1.0.151
        serde_urlencoded@0.7.1
        sha1@0.10.6
        sha2@0.11.0
        shlex@1.3.0
        signature@3.0.0
        siphasher@1.0.3
        slab@0.4.11
        smallvec@1.15.1
        socket2@0.5.10
        socket2@0.6.5
        stable_deref_trait@1.2.0
        stringprep@0.1.5
        subtle@2.6.1
        syn@2.0.104
        syn@3.0.3
        sync_wrapper@1.0.2
        synstructure@0.13.2
        target-lexicon@0.13.5
        thiserror-impl@2.0.12
        thiserror@2.0.12
        tinystr@0.8.1
        tinyvec@1.9.0
        tinyvec_macros@0.1.1
        tokio-postgres@0.7.18
        tokio-rustls@0.26.2
        tokio-util@0.7.15
        tokio@1.53.1
        tower-http@0.6.8
        tower-layer@0.3.3
        tower-service@0.3.3
        tower@0.5.2
        tracing-core@0.1.34
        tracing@0.1.41
        try-lock@0.2.5
        typenum@1.18.0
        ulid@3.0.0
        unicode-bidi@0.3.18
        unicode-ident@1.0.18
        unicode-normalization@0.1.25
        unicode-properties@0.1.4
        untrusted@0.9.0
        url@2.5.4
        utf8_iter@1.0.4
        version_check@0.9.5
        want@0.3.1
        wasi@0.11.1+wasi-snapshot-preview1
        wasi@0.14.7+wasi-0.2.4
        wasip2@1.0.4+wasi-0.2.12
        wasite@1.0.2
        wasm-bindgen-futures@0.4.78
        wasm-bindgen-macro-support@0.2.128
        wasm-bindgen-macro@0.2.128
        wasm-bindgen-shared@0.2.128
        wasm-bindgen@0.2.128
        wasm-streams@0.4.2
        web-sys@0.3.105
        web-time@1.1.0
        whoami@2.1.3
        windows-link@0.2.1
        windows-sys@0.52.0
        windows-sys@0.59.0
        windows-sys@0.61.2
        windows-targets@0.52.6
        windows_aarch64_gnullvm@0.52.6
        windows_aarch64_msvc@0.52.6
        windows_i686_gnu@0.52.6
        windows_i686_gnullvm@0.52.6
        windows_i686_msvc@0.52.6
        windows_x86_64_gnu@0.52.6
        windows_x86_64_gnullvm@0.52.6
        windows_x86_64_msvc@0.52.6
        wit-bindgen@0.57.1
        writeable@0.6.1
        yoke-derive@0.8.0
        yoke@0.8.0
        zerofrom-derive@0.1.6
        zerofrom@0.1.6
        zeroize@1.8.1
        zerotrie@0.2.2
        zerovec-derive@0.11.1
        zerovec@0.11.2
        zmij@1.0.19
"

inherit cargo distutils-r1 multiprocessing optfeature systemd

DESCRIPTION="Reference implementation of Matrix homeserver"
HOMEPAGE="
	https://matrix.org/
	https://github.com/element-hq/synapse
"
SRC_URI="
	https://github.com/element-hq/${PN}/archive/v${PV}.tar.gz
		-> ${P}.gh.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="|| ( AGPL-3+ Element-Commercial )"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD ISC MIT Unicode-3.0
"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~ppc64"
IUSE="postgres redis selinux systemd test"
RESTRICT="!test? ( test )"

RDEPEND="
	acct-user/synapse
	acct-group/synapse
	dev-python/attrs[${PYTHON_USEDEP}]
	dev-python/bcrypt[${PYTHON_USEDEP}]
	dev-python/beautifulsoup4[${PYTHON_USEDEP}]
	dev-python/bleach[${PYTHON_USEDEP}]
	>=dev-python/canonicaljson-2[${PYTHON_USEDEP}]
	dev-python/cryptography[${PYTHON_USEDEP}]
	dev-python/ijson[${PYTHON_USEDEP}]
	dev-python/immutabledict[${PYTHON_USEDEP}]
	>=dev-python/jinja2-3.0[${PYTHON_USEDEP}]
	dev-python/jsonschema[${PYTHON_USEDEP}]
	>=dev-python/matrix-common-1.3.0[${PYTHON_USEDEP}]
	dev-python/msgpack[${PYTHON_USEDEP}]
	dev-python/netaddr[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/phonenumbers[${PYTHON_USEDEP}]
	>=dev-python/pillow-10.0.1[${PYTHON_USEDEP},webp]
	dev-python/prometheus-client[${PYTHON_USEDEP}]
	dev-python/pyasn1-modules[${PYTHON_USEDEP}]
	dev-python/pyasn1[${PYTHON_USEDEP}]
	dev-python/pydantic[${PYTHON_USEDEP}]
	dev-python/pymacaroons[${PYTHON_USEDEP}]
	dev-python/pyopenssl[${PYTHON_USEDEP}]
	>=dev-python/python-multipart-0.0.12-r100[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	dev-python/service-identity[${PYTHON_USEDEP}]
	dev-python/signedjson[${PYTHON_USEDEP}]
	dev-python/sortedcontainers[${PYTHON_USEDEP}]
	dev-python/treq[${PYTHON_USEDEP}]
	dev-python/twisted[${PYTHON_USEDEP}]
	dev-python/typing-extensions[${PYTHON_USEDEP}]
	dev-python/unpaddedbase64[${PYTHON_USEDEP}]
	postgres? ( dev-python/psycopg:2[${PYTHON_USEDEP}] )
	selinux? ( sec-policy/selinux-matrixd )
	systemd? ( dev-python/python-systemd[${PYTHON_USEDEP}] )
	redis? (
        >=dev-python/txredisapi-1.4.12[${PYTHON_USEDEP}]
        <dev-python/txredisapi-1.6.0[${PYTHON_USEDEP}]
        dev-python/hiredis[${PYTHON_USEDEP}]
    )
"
BDEPEND="
	acct-user/synapse
	acct-group/synapse
	dev-python/setuptools-rust[${PYTHON_USEDEP}]
	test? (
		${RDEPEND}
		dev-python/hiredis[${PYTHON_USEDEP}]
		dev-python/idna[${PYTHON_USEDEP}]
		dev-python/lxml[${PYTHON_USEDEP}]
		dev-python/parameterized[${PYTHON_USEDEP}]
		dev-python/txredisapi[${PYTHON_USEDEP}]
		postgres? ( dev-db/postgresql[server] )
	)
"

# Rust extension
QA_FLAGS_IGNORED="usr/lib/python3.*/site-packages/synapse/synapse_rust.abi3.so"

src_prepare() {
	# Upstream added transitive dependencies to pyproject.toml in PR [1]. Some
	# of them are no longer depencencies of direct dependencies, but synapse
	# checks for them anyway, and throws an error if they are not present.
	# Following sed removes the those causing failures.
	#
	# [1] https://github.com/element-hq/synapse/pull/19289
	sed -i -e '/pyrsistent/d' -e '/pyparsing/d' pyproject.toml || die

	distutils-r1_src_prepare
}

src_test() {
	if use postgres; then
		einfo "Preparing postgres test instance"
		initdb --pgdata="${T}/pgsql" || die
		pg_ctl --wait --pgdata="${T}/pgsql" start \
			--options="-h '' -k '${T}'" || die
		createdb --host="${T}" synapse_test || die

		# See https://matrix-org.github.io/synapse/latest/development/contributing_guide.html#running-tests-under-postgresql
		local -x SYNAPSE_POSTGRES=1
		local -x SYNAPSE_POSTGRES_HOST="${T}"
	fi

	# This remove is necessary otherwise python is not able to locate
	# synapse_rust.abi3.so.
	rm -rf synapse || die

	nonfatal distutils-r1_src_test
	local ret=${?}

	if use postgres; then
		einfo "Stopping postgres test instance"
		pg_ctl --wait --pgdata="${T}/pgsql" stop || die
	fi

	[[ ${ret} -ne 0 ]] && die
}

python_test() {
	"${EPYTHON}" -m twisted.trial -j "$(makeopts_jobs)" tests
}

src_install() {
	distutils-r1_src_install
	keepdir /var/{lib,log}/synapse /etc/synapse
	fowners synapse:synapse /var/{lib,log}/synapse /etc/synapse
	fperms 0750 /var/{lib,log}/synapse /etc/synapse
	newinitd "${FILESDIR}/${PN}.initd-r1" "${PN}"
	systemd_dounit "${FILESDIR}/synapse.service"
}

pkg_postinst() {
	optfeature "Redis support" dev-python/txredisapi
	optfeature "URL previews" dev-python/lxml
	optfeature "VoIP relaying on your homeserver with turn" net-im/coturn

	if [[ -z "${REPLACING_VERSIONS}" ]]; then
		einfo
		elog "In order to generate initial configuration run:"
		elog "sudo -u synapse synapse_homeserver \\"
		elog "    --server-name matrix.domain.tld \\"
		elog "    --config-path /etc/synapse/homeserver.yaml \\"
		elog "    --generate-config \\"
		elog "    --data-directory /var/lib/synapse \\"
		elog "    --report-stats=no"
		einfo
	else
		einfo
		elog "Please refer to upgrade notes if any special steps are required"
		elog "to upgrade from the version you currently have installed:"
		elog
		elog "  https://github.com/element-hq/synapse/blob/develop/docs/upgrade.md"
		einfo
	fi
}
