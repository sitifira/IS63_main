<?php
include("../koneksi.php");

// Create dosen table
$sql = "CREATE TABLE IF NOT EXISTS dosen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    nidn VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100),
    rumpun VARCHAR(50),
    no_hp VARCHAR(20),
    foto VARCHAR(255)
)";

if (mysqli_query($koneksi, $sql)) {
    echo "Table 'dosen' created successfully or already exists.";
} else {
    echo "Error creating table: " . mysqli_error($koneksi);
}

mysqli_close($koneksi);
?>