# third_party

Hier liegen die externen Komponenten dieses Repositories mit gepinnten Versionen und Prüfsummen.

## reMarkable Paper Pro SDK (`rmpp-sdk/`)

Das offizielle SDK von reMarkable (Yocto-basierte Cross-Toolchain) wird **nicht** direkt in Git
eingecheckt (der Installer ist ~409 MB groß und überschreitet damit GitHubs Dateigröße). Stattdessen
liegt hier `rmpp-sdk/fetch-sdk.sh`, das die exakte, per SHA-256 gepinnte Version herunterlädt und
installiert:

| Eigenschaft | Wert |
| --- | --- |
| Produkt | reMarkable Paper Pro (Codename `ferrari`) |
| reMarkable OS | 3.29.1.0 (Image `remarkable-production-image-6.0.112`) |
| Host | x86_64 Linux |
| Ziel | aarch64 (`cortexa53-crypto-remarkable-linux`, `aarch64-remarkable-linux-gcc`) |
| Download | `https://storage.googleapis.com/remarkable-codex-toolchain/3.29.1.0/remarkable-production-image-6.0.112-ferrari-public-x86_64-toolchain.sh` |
| SHA-256 | `e517362f102f77e0b140c0ed53a74bea8a3e6fe4048199ea44df7d9af2683ebb` |

Quellen/Lizenz: <https://developer.remarkable.com/documentation/sdk> und <https://developer.remarkable.com/links>

Verwendung:

```sh
third_party/rmpp-sdk/fetch-sdk.sh /opt/rmpp-sdk
source /opt/rmpp-sdk/environment-setup-cortexa53-crypto-remarkable-linux
$CC hello.c -o hello-rmpp   # aarch64-Binary für das Paper Pro
```

## links2 (`links2/`)

Der Webbrowser **links2 2.30** (Twibright Labs, GPL) liegt als original Tarball im Repository
(geprüft per SHA-256 in `links-2.30.tar.gz.sha256`):

- Upstream: <http://links.twibright.com/download/links-2.30.tar.gz>
- SHA-256: `7f0d54f4f7d1f094c25c9cbd657f98bc998311122563b1d757c9aeb1d3423b9e`

Unter `links2/patches/` liegt ein minimaler Patch, der den Build mit dem aktuellen glibc im
reMarkable-SDK ermöglicht (`strchr` liefert `const char *`; siehe z. B. den analogen Fix
`links-2.30-glibc-2.43-const.patch` in Gentoo). Der Patch wird in der CI-Pipeline vor dem Bau
angewendet.
