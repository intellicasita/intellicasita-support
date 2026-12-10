#!/bin/sh
# IntelliCasita Support - installer for Debian 13 (64-bit PC).
#
# Usage (from the guide at https://github.com/intellicasita/intellicasita-support):
#   wget -qO- https://intellicasita.github.io/intellicasita-support/install.sh | sudo sh
#
# What it does, nothing more:
#   1. adds IntelliCasita's package source (signed; apt checks every download against the key below),
#   2. installs the "intellicasita-support" app with apt (later updates arrive with normal Debian updates),
#   3. opens the app for the person who installed it.
# It does not change your network, firewall, SSH settings or any other software.
# The whole script is inside main() so nothing runs until it has been downloaded completely.

main() {
    set -eu
    REPO_URL="https://intellicasita.github.io/intellicasita-support/apt"
    KEY_FILE=/etc/apt/keyrings/intellicasita-archive-keyring.asc
    SOURCE_FILE=/etc/apt/sources.list.d/intellicasita.sources

    say() { printf '%s\n' "$*"; }
    fail() { printf '\nIntelliCasita Support was NOT installed: %s\nIf you need help, write to support@intellicasita.com\n' "$*" >&2; exit 1; }

    [ "$(id -u)" -eq 0 ] || fail "please run the command exactly as shown in the guide (with sudo)."
    [ -r /etc/os-release ] || fail "this does not look like Debian 13."
    os_id=$(. /etc/os-release && printf '%s' "${ID:-}")
    os_version=$(. /etc/os-release && printf '%s' "${VERSION_ID:-}")
    [ "${os_id}" = debian ] && [ "${os_version%%.*}" = 13 ] || fail "this computer is not running Debian 13."
    [ "$(dpkg --print-architecture)" = amd64 ] || fail "only 64-bit PCs (amd64) are supported."

    say "IntelliCasita Support: adding the IntelliCasita package source..."
    install -d -m 0755 /etc/apt/keyrings
    umask 022
    cat > "${KEY_FILE}.tmp" <<'KEY'
-----BEGIN PGP PUBLIC KEY BLOCK-----

mDMEaxrxHhYJKwYBBAHaRw8BAQdAtJkZhqCs3tm+DclkUhpoxlQz9a7bQsz9qlmY
/0Xn4O20SkludGVsbGlDYXNpdGEgUGFja2FnZSBTaWduaW5nIChhcHQgcmVwb3Np
dG9yeSkgPHN1cHBvcnRAaW50ZWxsaWNhc2l0YS5jb20+iJAEExYKADgWIQRp5BSm
9xBrHlNPQoAAAkvAX5FpJAUCaxrxHgIbAwULCQgHAgYVCgkICwIEFgIDAQIeAQIX
gAAKCRAAAkvAX5FpJB58AQCUPN7AvyJWdSMzQwx51K0mlz5Uh345SgcvtNhBgy9q
XQD/ZpYJbjRSKxL0AawnZ3Qet+IhBPTGeVHarbT+qjoHag0=
=BAK+
-----END PGP PUBLIC KEY BLOCK-----
KEY
    chmod 0644 "${KEY_FILE}.tmp"
    mv -f "${KEY_FILE}.tmp" "${KEY_FILE}"
    cat > "${SOURCE_FILE}.tmp" <<EOF
# IntelliCasita Support (signing key fingerprint 69E414A6F7106B1E534F428000024BC05F916924)
Types: deb
URIs: ${REPO_URL}
Suites: stable
Components: main
Architectures: amd64
Signed-By: ${KEY_FILE}
EOF
    chmod 0644 "${SOURCE_FILE}.tmp"
    mv -f "${SOURCE_FILE}.tmp" "${SOURCE_FILE}"

    say "IntelliCasita Support: checking for packages (this can take a minute)..."
    if ! apt-get update -q </dev/null; then
        say "Some other package sources could not be reached; continuing with the IntelliCasita source."
        apt-get update -q -o Dir::Etc::sourcelist="${SOURCE_FILE}" -o Dir::Etc::sourceparts=- \
            -o APT::Get::List-Cleanup=0 </dev/null || fail "the IntelliCasita package source could not be reached. Check the internet connection and try again."
    fi

    say "IntelliCasita Support: installing..."
    DEBIAN_FRONTEND=noninteractive apt-get install -y -q intellicasita-support </dev/null \
        || fail "the installation reported an error (see the messages above)."
    dpkg-query -W -f='${Status}' intellicasita-support 2>/dev/null | grep -q 'install ok installed' \
        || fail "the app is not installed after the installation step."

    # Open the app for the person who installed it (best effort; the menu entry always works).
    user=""
    for candidate in "${SUDO_USER:-}" "${PKEXEC_UID:-}" "$(cat /proc/self/loginuid 2>/dev/null || true)"; do
        [ -n "${candidate}" ] || continue
        entry=$(getent passwd "${candidate}" 2>/dev/null) || continue
        name=${entry%%:*}; rest=${entry#*:}; rest=${rest#*:}; uid=${rest%%:*}
        case "${uid}" in ''|*[!0-9]*) continue ;; esac
        if [ "${uid}" -ge 1000 ] && [ "${uid}" -le 59999 ]; then user=${name}; break; fi
    done
    opened=no
    if [ -n "${user}" ] && [ -S "/run/user/${uid}/bus" ]; then
        as_user() {
            runuser -u "${user}" -- env XDG_RUNTIME_DIR="/run/user/${uid}" \
                DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/${uid}/bus" "$@" </dev/null 2>/dev/null
        }
        # Only when that person has a desktop session open (otherwise nothing could show a window).
        if as_user systemctl --user show-environment | grep -Eq '^(DISPLAY|WAYLAND_DISPLAY)='; then
            sleep 2
            if as_user systemd-run --user --quiet --collect --no-block /usr/bin/intellicasita-support open >/dev/null; then
                opened=yes
            fi
        fi
    fi

    say ""
    say "Done. IntelliCasita Support is installed."
    if [ "${opened}" = yes ]; then
        say "It is opening in your web browser now. Later, open it from the applications menu: \"IntelliCasita Support\"."
    else
        say "Open it from the applications menu: \"IntelliCasita Support\"."
    fi
}

main "$@"
