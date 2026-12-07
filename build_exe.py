"""Builds 'DayZ Server Admin.exe' (friends' edition) with Nuitka. Run by build_exe.bat. Everything is logged to build_log.txt."""
import sys, os, subprocess, time, shutil, platform
HERE = os.path.dirname(os.path.abspath(__file__))
LOG = open(os.path.join(HERE, "build_log.txt"), "w", encoding="utf-8", buffering=1)
def log(*a):
    t = " ".join(str(x) for x in a); print(t, flush=True); LOG.write(t + "\n")
def run(cmd, **kw):
    log(">", " ".join(cmd))
    p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, cwd=HERE, **kw)
    for line in iter(p.stdout.readline, b""):
        log("   " + line.decode("utf-8", "replace").rstrip())
    return p.wait()
log("Build started", time.strftime("%Y-%m-%d %H:%M:%S"))
log("Python", sys.version.replace("\n", " "), "|", sys.executable, "|", platform.machine())
if platform.machine().lower() not in ("amd64", "x86_64"): log("WARNING: not 64-bit Python")
py = sys.executable
rc = run([py, "-m", "pip", "install", "--upgrade", "--user", "nuitka", "ordered-set", "zstandard", "paramiko"])
if rc != 0: log("FAILED: pip install (rc %d)" % rc); sys.exit(1)
src = os.path.join(HERE, "dayz_server_panel.py")
args = [py, "-m", "nuitka", "--mode=onefile", "--assume-yes-for-downloads", "--output-dir=" + os.path.join(HERE, "dist"),
        "--output-filename=DayZ Server Admin.exe", "--windows-icon-from-ico=" + os.path.join(HERE, "icon", "dayz_server_admin.ico"), "--windows-console-mode=force", "--follow-imports",
        "--include-package=paramiko", "--include-package=cryptography", "--include-package=bcrypt", "--include-package=nacl",
        "--company-name=DayZ Server Admin", "--product-name=DayZ Server Admin", "--file-version=1.0.0.0", "--product-version=1.0.0.0",
        "--file-description=DayZ Server Admin", "--remove-output"]
# Nuitka packs vcruntime140*.dll itself; the remaining 'Windows Runtime' (UCRT) is built into Windows 10 and 11.
if sys.version_info >= (3, 13) and not shutil.which("cl"):
    args.append("--zig"); log("Python 3.13+ without Visual Studio: using the Zig C compiler (Nuitka downloads it).")
rc = run(args + [src])
exe = os.path.join(HERE, "dist", "DayZ Server Admin.exe")
if rc == 0 and os.path.isfile(exe):
    log("BUILD OK:", exe, "%.1f MB" % (os.path.getsize(exe) / 1048576.0))
else:
    log("BUILD FAILED (rc %d)" % rc)
# ---- the installer (Inno Setup): DayZ Server Admin Setup.exe ----
def find_iscc():
    import glob
    c = []
    for base in (os.environ.get("ProgramFiles", r"C:\Program Files"), os.environ.get("ProgramFiles(x86)", r"C:\Program Files (x86)"),
                 os.path.join(os.environ.get("LOCALAPPDATA", ""), "Programs")):
        c += glob.glob(os.path.join(base, "Inno Setup*", "ISCC.exe"))
    return sorted(c, reverse=True)[0] if c else ""
if rc == 0 and os.path.isfile(exe):
    iscc = find_iscc()
    if not iscc:
        log("Inno Setup is not installed: downloading Inno Setup 7.1.1 (once, about 7 MB) and installing it for this user...")
        import urllib.request
        url = "https://github.com/jrsoftware/issrc/releases/download/is-7_1_1/innosetup-7.1.1-x64.exe"
        inst = os.path.join(os.environ.get("TEMP", HERE), "innosetup-7.1.1-x64.exe")
        try:
            urllib.request.urlretrieve(url, inst)
            run([inst, "/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART", "/CURRENTUSER", "/SP-"])
        except Exception as e:
            log("Could not get Inno Setup:", e)
        iscc = find_iscc()
    if not iscc:
        log("INSTALLER SKIPPED: Inno Setup was not found (the exe above still works on its own).")
    else:
        log("Making the installer with", iscc)
        rc2 = run([iscc, "/Q", "/DAppVer=1.0.0", os.path.join(HERE, "installer.iss")])
        setup = os.path.join(HERE, "dist", "DayZ Server Admin Setup.exe")
        if rc2 == 0 and os.path.isfile(setup): log("INSTALLER OK:", setup, "%.1f MB" % (os.path.getsize(setup) / 1048576.0))
        else: log("INSTALLER FAILED (rc %d)" % rc2)
log("Build finished", time.strftime("%Y-%m-%d %H:%M:%S"))
