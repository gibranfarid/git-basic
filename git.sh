#!/bin/bash
# git.sh - Menu bantu untuk perintah Git sehari-hari
# Cara pakai: chmod +x git.sh && ./git.sh

# Pastikan dijalankan di dalam repo Git
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Error: folder ini bukan repository Git."
    exit 1
fi

cabang_sekarang() {
    git branch --show-current
}

tampilkan_menu() {
    echo
    echo "=============================="
    echo "   GIT HELPER  (branch: $(cabang_sekarang))"
    echo "=============================="
    echo "1) Lihat status"
    echo "2) Add + Commit + Push"
    echo "3) Pull dari GitHub"
    echo "4) Buat branch baru"
    echo "5) Pindah branch"
    echo "6) Lihat riwayat commit"
    echo "7) Keluar"
    echo "------------------------------"
}

while true; do
    tampilkan_menu
    read -rp "Pilih menu [1-7]: " pilihan

    case "$pilihan" in
        1)
            git status
            ;;
        2)
            read -rp "Pesan commit: " pesan
            if [ -z "$pesan" ]; then
                echo "Pesan commit tidak boleh kosong."
            else
                git add .
                git commit -m "$pesan" && git push -u origin "$(cabang_sekarang)"
            fi
            ;;
        3)
            git pull origin "$(cabang_sekarang)"
            ;;
        4)
            read -rp "Nama branch baru: " nama
            [ -n "$nama" ] && git checkout -b "$nama"
            ;;
        5)
            git branch
            read -rp "Pindah ke branch: " nama
            [ -n "$nama" ] && git checkout "$nama"
            ;;
        6)
            git log --oneline --graph --decorate -10
            ;;
        7)
            echo "Sampai jumpa!"
            break
            ;;
        *)
            echo "Pilihan tidak valid."
            ;;
    esac
done
