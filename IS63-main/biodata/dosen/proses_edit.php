<?php
include("../koneksi.php");

// Ambil data form
$id = $_POST['id'];
$nidn = $_POST['nidn'];
$nama = $_POST['nama'];
$rumpun = $_POST['rumpun'];
$email = $_POST['email'];
$no_hp = $_POST['no_hp'];
$nama_foto = $_FILES['foto']['name'];
$tmp_foto = $_FILES['foto']['tmp_name'];

// Jika upload foto baru
if ($nama_foto != "") {

    // hapus foto lama
    if (file_exists("../fotoDosen/" . $foto_lama)) {
        unlink("../fotoDosen/" . $foto_lama);
    }

    // upload foto baru
    move_uploaded_file($tmp_foto, "../fotoSiswa/" . $nama_foto);

    // update + foto
    $query = "UPDATE dosen SET 
                nidn='$nidn', nama='$nama', rumpun='$rumpun',
                email='$email', no_hp='$no_hp', foto='$nama_foto' 
              WHERE id='$id'";

} else {

    // update data
    $query = "UPDATE dosen SET 
                nidn='$nidn', nama='$nama', rumpun='$rumpun',
                email='$email', no_hp='$no_hp'
              WHERE id='$id'";
}

$tambah = mysqli_query($koneksi, $query);

// cek status
if ($tambah) {
    header("Location: index.php");
} else {
    echo "Data gagal diupdate";
}
?>