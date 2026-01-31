<?php
include("../koneksi.php");

// Ambil data form
$id = $_POST['id'];
$kode_jrs = $_POST['kode_jrs'];
$nama_jrs = $_POST['nama_jrs'];



    // update data
    $query = "UPDATE jurusan SET 
                kode_jrs='$kode_jrs', nama_jrs='$nama_jrs'
              WHERE id='$id'";

$tambah = mysqli_query($koneksi, $query);

// cek status
if ($tambah) {
    header("Location: index.php");
} else {
    echo "Data gagal diupdate";
}
?>