# Maintainer: r8125-dkms repo

_pkgname=r8125
pkgname=r8125-dkms
pkgver=9.016.01
pkgrel=1
pkgdesc="Realtek r8125 2.5GbE kernel module (DKMS)"
arch=('any')
url="https://www.realtek.com/Download/List?cate_id=584"
license=('custom')
depends=('dkms')
optdepends=(
    'linux-headers: build module for the default kernel'
    'linux-lts-headers: build module for the LTS kernel'
)
provides=("${pkgname}=${pkgver}")
conflicts=("${pkgname}")
backup=("etc/modprobe.d/${pkgname}.conf")
install="${pkgname}.install"

# The driver source lives in ./${_pkgname}-${pkgver}/ alongside this PKGBUILD;
# nothing to fetch.
source=()
sha256sums=()

_upstream_dir="${_pkgname}-${pkgver}"

package() {
    local instdir="${pkgdir}/usr/src/${_pkgname}-${pkgver}"
    local upstream="${startdir}/${_upstream_dir}"

    install -dm755 "${instdir}"
    install -Dm644 "${startdir}/dkms.conf" "${instdir}/dkms.conf"
    cp -a "${upstream}/src" "${instdir}/"

    # The upstream top-level Makefile expands `all: clean modules install`
    # and the src/Makefile splits into a dual-personality (kbuild vs. user)
    # form that breaks when DKMS pre-sets KERNELRELEASE. Replace the
    # top-level Makefile with a thin wrapper that drives kbuild directly
    # via M=$(CURDIR)/src so DKMS can call `make modules` cleanly.
    cat >"${instdir}/Makefile" <<'MAKEFILE_EOF'
KERNELDIR ?= /lib/modules/$(shell uname -r)/build

.PHONY: modules clean
modules:
	$(MAKE) -C $(KERNELDIR) M=$(CURDIR)/src modules

clean:
	$(MAKE) -C $(KERNELDIR) M=$(CURDIR)/src clean
MAKEFILE_EOF

    # Strip any compiled artefacts that might be lingering in src/
    find "${instdir}/src" \
        \( -name '*.o' -o -name '*.ko' -o -name '*.mod' -o -name '*.mod.c' \
           -o -name '*.cmd' -o -name '.tmp_versions' -o -name 'Module.symvers' \
           -o -name 'modules.order' \) \
        -exec rm -rf {} + 2>/dev/null || true

    # Blacklist the in-tree r8169 driver so r8125 wins for supported chipsets.
    install -Dm644 "${startdir}/${pkgname}.conf" \
        "${pkgdir}/etc/modprobe.d/${pkgname}.conf"
}
