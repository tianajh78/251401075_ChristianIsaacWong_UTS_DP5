program No3UTS;
uses crt;

var
    i, j: integer;

begin
clrscr;

    // Pola segitiga naik
    for i := 1 to 3 do
    begin
        for j := 1 to i do
        write('*');
        writeln;
    end;

    // Pola turun-naik
    for i := 8 downto 6 do
    begin
        for j := 1 to i do
        write('*');
        writeln;
    end;

    for i := 7 to 8 do
    begin
        for j := 1 to i do
        write('*');
        writeln;
    end;

end.