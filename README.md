# Remarkable-Webbrowser-sandbox

Sandbox-Repository zum Bauen von Browser-Beispielen – nativ (Qt WebView) und cross-kompiliert
für das **reMarkable Paper Pro** (offizielles SDK, aarch64) – inklusive des Text-/Grafik-Webbrowsers
**links2**.

## Inhalt

| Pfad | Beschreibung |
| --- | --- |
| `examples/qt-minibrowser/` | Qt WebView Minibrowser-Beispiel (aus [qt/qtwebview](https://github.com/qt/qtwebview), Branch 6.10; Doku: [Qt WebView Minibrowser](https://doc.qt.io/qt-6/qtwebview-minibrowser-example.html)) |
| `examples/rmpp-hello-world/` | Hello-World-Programm, das mit der reMarkable Paper Pro SDK cross-kompiliert wird |
| `third_party/rmpp-sdk/` | gepinnter Download des offiziellen reMarkable Paper Pro SDK (OS 3.29.1.0, Codename `ferrari`, SHA-256-geprüft) – siehe `third_party/README.md` |
| `third_party/links2/` | links2 2.30 Tarball (SHA-256-geprüft) + Patch für den Build mit dem SDK-glibc |
| `.github/workflows/` | drei getrennte CI-Pipelines (siehe unten) |

## CI-Pipelines (GitHub Actions)

Jede Pipeline läuft bei jedem Push und jedem Pull Request und lädt ihr Binary als Workflow-Artefakt hoch:

1. **`CI 1: Qt WebView Minibrowser`** (`.github/workflows/qt-minibrowser.yml`) – baut das Qt-6-Beispiel
   nativ auf `ubuntu-26.04` (Qt 6.10 aus apt). Artefakt: `minibrowser-linux-x86_64`.
2. **`CI 2: reMarkable Paper Pro Hello World`** (`.github/workflows/rmpp-hello-world.yml`) – lädt das
   offizielle Paper-Pro-SDK, cross-kompiliert `examples/rmpp-hello-world/hello.c` nach aarch64.
   Artefakt: `rmpp-hello-world-aarch64`.
3. **`CI 3: links2 für reMarkable Paper Pro`** (`.github/workflows/links2-rmpp.yml`) – baut links2 2.30
   (gepatcht) mit derselben SDK gegen `aarch64-remarkable-linux` (Framebuffer-/Textmodus, mit OpenSSL).
   Artefakt: `links2-rmpp-aarch64`.

## Lokal bauen

```sh
# 1) Qt-Minibrowser (nativ, Qt 6)
cmake -S examples/qt-minibrowser -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build

# 2) Hello World für das reMarkable Paper Pro
third_party/rmpp-sdk/fetch-sdk.sh /opt/rmpp-sdk
source /opt/rmpp-sdk/environment-setup-cortexa53-crypto-remarkable-linux
$CC examples/rmpp-hello-world/hello.c -o hello-rmpp

# 3) links2 für das reMarkable Paper Pro
cd third_party/links2 && sha256sum -c links-2.30.tar.gz.sha256
mkdir -p build && tar -xzf links-2.30.tar.gz -C build
git apply --directory=build/links-2.30 third_party/links2/patches/links-2.30-const-strchr.patch
cd build/links-2.30
./configure --host=aarch64-remarkable-linux --without-x --without-svgalib --without-directfb \
  --without-gpm --without-freetype --with-ssl --prefix=/usr
make -j"$(nproc)"   # Ergebnis: ./links (aarch64)
```

Das aarch64-Binary kann per SSH auf ein reMarkable Paper Pro mit aktiviertem Entwicklermodus
kopiert werden (Standard-Adresse `root@10.11.99.1`).
