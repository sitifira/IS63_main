<?php
#1. Meng-koneksikan PHP ke MySQL
include("../koneksi.php");

#2. Mengambil Value dari Form Tambah
$kode_jrs = $_POST['kode_jrs'];
$nama_jrs = $_POST['nama_jrs'];


#3. Query Insert (proses tambah data)
$query = "INSERT INTO jurusan (kode_jrs,nama_jrs) 
    VALUES ('$kode_jrs','$nama_jrs')";

#4. Eksekusi query dan cek hasilnya
$tambah = mysqli_query($koneksi, $query);

if ($tambah) {
    header("location:index.php");
} else {
    echo "Data Gagal ditambah";
}
?>