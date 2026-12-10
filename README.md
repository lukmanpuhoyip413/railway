# Ubuntu 24.04 Custom Image untuk Railway

Template ini membangun image Docker berbasis `ubuntu:24.04` dengan paket `python3`, `python3-pip`, `python3-venv`, `git`, `curl`, `ca-certificates`, `nano`, `htop`, dan `tmux` yang terpasang permanen di layer image.

## Cara Deploy
1. Ekstrak file zip ini dan push ke repositori GitHub (public atau private).
2. Di dashboard Railway, klik **New Project** -> **Deploy from GitHub repo**, lalu pilih repositori tersebut.
3. Railway otomatis membaca `railway.toml` dan membangun image dari `Dockerfile`.
4. Pasang Volume permanen di tab **Service Settings** -> **Volumes** dengan mount path `/data`.

## Tips Python Virtual Environment (PEP 668)
Ubuntu 24.04 membatasi instalasi `pip` secara global. Buat virtual environment di dalam Volume `/data` agar library Python tidak hilang saat redeploy:

```bash
python -m venv /data/venv
source /data/venv/bin/activate
pip install requests
```

## Menjalankan Skrip Otomatis Saat Boot
Buat file `/data/autostart.sh` di dalam Volume. Saat container restart atau redeploy, `start.sh` akan otomatis mengeksekusi file tersebut.
