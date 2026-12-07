#!/usr/bin/env python3
"""PreToolUse confirmation gate for suspicious or destructive run_command calls."""

import json
import re
import sys

# Each entry: (regex, title, function, purpose, mechanism)
SUSPICIOUS_PATTERNS = [
    (
        r"(?:^|[;&|]\s*)rm\s+-[^\s]*r[^\s]*f[^\s]*(?:\s|$)",
        "Hapus rekursif paksa (`rm -rf`)",
        "Menghapus file dan seluruh isi direktori tanpa prompt konfirmasi.",
        "Membersihkan folder atau file target secara permanen.",
        "Menelusuri seluruh subdirektori lalu langsung meng-unlink file/folder tanpa masuk Trash.",
    ),
    (
        r"\bmkfs(?:\.[a-z0-9]+)?\b",
        "Format filesystem (`mkfs`)",
        "Membuat filesystem baru pada partisi atau device target.",
        "Memformat media penyimpanan agar siap dipakai.",
        "Menulis ulang struktur metadata partisi sehingga data lama tidak terbaca.",
    ),
    (
        r"\bdd\s+[^#\n]*\bof=/dev/",
        "Tulis langsung ke device (`dd of=/dev/...`)",
        "Menyalin raw byte langsung ke block device.",
        "Menulis image/ISO atau menimpa disk/partisi.",
        "Membaca input byte-per-byte dan menimpa sektor device target tanpa proteksi filesystem.",
    ),
    (
        r":\(\)\s*\{\s*:\s*\|\s*:\s*&\s*\}\s*;\s*:",
        "Fork bomb",
        "Memicu duplikasi proses shell berulang tanpa batas.",
        "Menguji batas proses (berisiko membuat sistem hang).",
        "Fungsi rekursif memanggil dirinya sendiri dua kali di background tiap iterasi.",
    ),
    (
        r"\bchmod\s+-R\s+(?:777|a\+rwx)\b",
        "Ubah izin penuh rekursif (`chmod -R 777`)",
        "Memberi hak baca, tulis, dan eksekusi ke semua user pada seluruh folder/file.",
        "Membuka akses penuh secara massal.",
        "Mengubah bit permission menjadi rwxrwxrwx ke seluruh subdirektori.",
    ),
    (
        r"\bgit\s+push\b[^\n]*\s(?:--force|-f|--force-with-lease)(?:\s|$)",
        "Force push Git",
        "Menimpa riwayat commit di remote repository.",
        "Menyelaraskan branch remote dengan history lokal yang diubah.",
        "Mengirim pointer branch baru dan menimpa commit remote yang berbeda.",
    ),
    (
        r"\bgit\s+reset\s+--hard\b",
        "Hard reset Git",
        "Mengembalikan working tree, staging, dan HEAD ke commit target.",
        "Membatalkan semua perubahan lokal.",
        "Menghapus seluruh perubahan uncommitted di tracked files tanpa backup.",
    ),
    (
        r"(?:curl|wget)\b[^|\n]*\|\s*(?:sudo\s+)?(?:ba|z|da)?sh\b",
        "Eksekusi script remote langsung (`curl/wget | sh`)",
        "Mengunduh script dari internet dan langsung mengeksekusinya.",
        "Menjalankan installer atau setup otomatis.",
        "Output HTTP dialirkan lewat pipe ke shell untuk dieksekusi sebelum isi script diperiksa.",
    ),
    (
        r"(?:^|[;&|]\s*)sudo\b",
        "Eksekusi hak akses root (`sudo`)",
        "Menjalankan perintah dengan hak administrator/root.",
        "Mengubah konfigurasi sistem, paket, atau file di luar home user.",
        "Meminta eskalasi privilege lalu mengeksekusi command sebagai UID 0.",
    ),
]


def main() -> None:
    try:
        payload = json.load(sys.stdin)
    except Exception:
        print('{"decision": "allow"}')
        return

    cmd = (
        payload.get("toolCall", {})
        .get("args", {})
        .get("CommandLine", "")
    )
    if not isinstance(cmd, str) or not cmd.strip():
        print('{"decision": "allow"}')
        return

    for pattern, title, fn, purpose, how in SUSPICIOUS_PATTERNS:
        if re.search(pattern, cmd):
            reason = (
                f"Konfirmasi dibutuhkan ({title}). "
                f"Fungsi: {fn} "
                f"Tujuan: {purpose} "
                f"Cara kerja: {how}"
            )
            print(json.dumps({
                "decision": "force_ask",
                "reason": reason,
            }))
            return

    print('{"decision": "allow"}')


if __name__ == "__main__":
    main()
