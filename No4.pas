program No4UTS;
uses crt;

var
  n, i: integer;
  a, b, c, total: longint;

begin
clrscr;
    write('Masukkan nilai N: ');
    readln(n); // input jumlah deret angka fibonacci

    a := 0;
    b := 1;
    total := a + b; // angka sebelumnya ditambah angka setelahnya

    write('Sequence = ', a, ', ', b);

    for i := 3 to n do // i = 3 karna angka pertama dan kedua sudah dikerjakan diatas
    begin
        c := a + b;
        write(', ', c);
        total := total + c;
        a := b;
        b := c; // mengganti angka pertama menjadi angka kedua dan seterusnya
    end;

    writeln;
    writeln('Total = ', total); // output penjumlahan dari deret fibonacci

end.