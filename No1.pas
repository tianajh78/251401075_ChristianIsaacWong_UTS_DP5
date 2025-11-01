program No1UTS;
uses crt;

var
    jmlBuku, jmlPulpen, jmlPensil, jmlPenghapus, jmlPenggaris: integer;
    totalSebelum, totalAkhir, potongan, diskon, tambahan: real;
    metode: string;

begin
clrscr;
  
    // Input jumlah barang
    write('Masukkan jumlah Buku = '); readln(jmlBuku);
    write('Masukkan jumlah Pulpen = '); readln(jmlPulpen);
    write('Masukkan jumlah Pensil = '); readln(jmlPensil);
    write('Masukkan jumlah Penghapus = '); readln(jmlPenghapus);
    write('Masukkan jumlah Penggaris = '); readln(jmlPenggaris);

    // Hitung total harga normal
    totalSebelum := (jmlBuku * 25000) + (jmlPulpen * 5000) + (jmlPensil * 3000) + (jmlPenghapus * 2000) + (jmlPenggaris * 4000);

    diskon := 0;
    potongan := 0;
    tambahan := 0; // semuanya dibuat memiliki nilai 0 dahulu

    // Diskon jika total >= 100.000
    if totalSebelum >= 100000 then
        diskon := totalSebelum * 0.10;

    // Input metode pembayaran
    write('Metode Pembayaran (QRIS/Tunai) = ');
    readln(metode);

    // Potongan/Pajak berdasarkan metode
    if (metode = 'QRIS') then
        potongan := potongan + 5000
    else if (metode = 'Tunai') then
        tambahan := (totalSebelum - diskon) * 0.05
    else
        writeln('Hanya QRIS/Tunai');

    // Hitung total akhir
    totalAkhir := totalSebelum - diskon - potongan + tambahan;

    // output hasil
    writeln;
    writeln('Total Harga sebelum discount = Rp ', totalSebelum:0:0);
    writeln('Seluruh potongan dan discount = Rp ', (diskon + potongan):0:0);
    writeln('Total Akhir = Rp ', totalAkhir:0:0);

end.