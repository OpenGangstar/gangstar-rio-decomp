"""Install the GCC 4.4.3 toolchain of Android NDK r8e for Windows.

Usage: python config/toolchain/setup_windows.py [directory]

Downloads the archive to <directory>/downloads unless a verified copy is there,
extracts only the ARM GCC 4.4.3 folder, and prints its bin directory.
The default directory is toolchain, which Git ignores.
"""

import hashlib
import shutil
import sys
import urllib.request
from pathlib import Path
from zipfile import ZipFile

URL = "https://dl.google.com/android/ndk/android-ndk-r8e-windows-x86.zip"
SHA256 = "b648065ae80e39b3974551bb073373cf6e7eb68e24c26627761e30b7105c0a92"
TOOLCHAIN = "android-ndk-r8e/toolchains/arm-linux-androideabi-4.4.3/"


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def main():
    destination = Path(sys.argv[1] if len(sys.argv) > 1 else "toolchain").resolve()
    archive = destination / "downloads" / URL.rsplit("/", 1)[1]
    if not archive.exists():
        archive.parent.mkdir(parents=True, exist_ok=True)
        partial = archive.with_suffix(".part")
        with urllib.request.urlopen(URL) as response, partial.open("wb") as output:
            shutil.copyfileobj(response, output, 1 << 20)
        partial.replace(archive)
    actual = digest(archive)
    if actual != SHA256:
        raise SystemExit(f"{archive}: unexpected SHA-256 {actual}")
    with ZipFile(archive) as package:
        members = [name for name in package.namelist() if name.startswith(TOOLCHAIN)]
        package.extractall(destination, members)
    print(destination / TOOLCHAIN / "prebuilt/windows/bin")


if __name__ == "__main__":
    main()
