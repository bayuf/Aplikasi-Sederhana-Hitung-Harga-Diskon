#!/bin/bash

# Deklarasi Variable
productName=""
productPrice=0
productDiscount=0

# Loop untuk proses tanpa henti
while [ true ]; do
    
    # Input Data
    read -p "Masukkan Nama Produk : " productName
    read -p "Masukkan Harga Produk : " productPrice
    read -p "Masukkan Diskon (%) : " productDiscount

    echo ""

    # Menampilkan detail harga
    echo "=== Detail Diskon ==="
    echo "Nama Produk   : $productName"
    echo "Harga Awal    : Rp. $productPrice"
    echo "Diskon        : $productDiscount%"

    # Proses menghitung Diskon
    potongan=$((productPrice * productDiscount / 100))
    totalPrice=$((productPrice-potongan))

    # Menampilkan harga setelah dapat Diskon
    echo "Potongan Harga: Rp. $potongan"
    echo "Harga Akhir   : Rp. $totalPrice"

    pilihan="t"
    read -p "Apakah ingin menghitung produk lain? (y/n): " pilihan
    
    # Memilih untuk lanjut atau menghentikan aplikasi
    if [ "${pilihan,,,}" = "y" ]; then
        clear
    else
        break
    fi 
done


