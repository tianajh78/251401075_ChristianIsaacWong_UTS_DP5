program No2UTS;
uses crt;

var
    angkaRahasia, tebakan: integer;

begin
clrscr;
    angkaRahasia := 5;  // Ubah angka ini sesuai keinginan (gatau cara generate randint)

    writeln('=== Program Tebak Angka Rahasia ^-^ ===');
    repeat
        write('Masukkan Tebakan: ');
        readln(tebakan); // Input tebakan

        if tebakan > angkaRahasia then
            writeln('Terlalu Besar!')
        else if tebakan < angkaRahasia then
            writeln('Terlalu Kecil!')
        else
            writeln('Selamat, kamu benar!');
    until tebakan = angkaRahasia; // Ulangi kode diatas sampai angkanya benar

end.