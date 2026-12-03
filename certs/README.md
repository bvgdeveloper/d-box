cd certs

mkcert -cert-file magenta.loc.crt -key-file magenta.loc.key magenta.loc "*.magenta.loc"
mkcert -cert-file magenta.loc.crt -key-file magenta.loc.key magenta.loc pma.loc "*.magenta.loc"
mkcert -cert-file wildcard.loc.crt -key-file wildcard.loc.key "localhost" "*.loc"


mkcert -cert-file wildcard.loc.crt -key-file wildcard.loc.key "localhost" "*.loc"



chrome://settings/certificates

killall chrome google-chrome-stable chromium 2>/dev/null || true
