# Maintainer: Emma Anderson

pkgname=agentic-keepawake-git
_pkgname=agentic-keepawake
pkgver=r1.3218575
pkgrel=1
pkgdesc='Keep a Linux machine awake with its displays off (KDE Plasma on Wayland)'
arch=('any')
url='https://github.com/draumaz/agentic-keepawake'
license=('LicenseRef-unknown')
depends=('bash' 'coreutils' 'grep' 'kwin' 'libkscreen' 'procps-ng' 'sudo' 'systemd')
makedepends=('git' 'make')
provides=("$_pkgname")
conflicts=("$_pkgname")
source=("$_pkgname::git+$url.git")
sha256sums=('SKIP')

pkgver() {
  cd "$_pkgname"
  if git describe --long --tags >/dev/null 2>&1; then
    git describe --long --tags | sed 's/^v//;s/\([^-]*-g\)/r\1/;s/-/./g'
  else
    printf 'r%s.%s' "$(git rev-list --count HEAD)" "$(git rev-parse --short=7 HEAD)"
  fi
}

build() {
  cd "$_pkgname"
  make
}

check() {
  cd "$_pkgname"
  make check
}

package() {
  cd "$_pkgname"
  make DESTDIR="$pkgdir" PREFIX=/usr install
}
