<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>belajar web programming</title>
</head>
<body>
    <p><a href="biodata/index.php" target="_blank">Buka Biodata di Browser</a></p>
    <?php
        // echo "Hello World";

        // variabel (menampung nilai)
        $nilai1 = 70;
        $nilai2 = 80;
        $nama = "Maulian";
        $rata2 = ($nilai1 + $nilai2) / 2;

        echo "Nama : <b>$nama</b>";
        echo "<br>";
        echo "nilai rata-ratanya adalah $rata2";

        // ATURAN MEMBUAT VARIABEL di PHP
        // 1. tidak boleh diawali oleh angka atau simbol kecuali _ underscore
        // 2. tidak boleh pakai spasi
        // 3. variable bersifat case sensitive

        // OPERATOR ARITMATIKA (+ - * / ** %)

        // STRUKTUR LOGIKA (if,elseif,else)dan PERULANGAN (LOOPING)
    ?>
</body>
</html>