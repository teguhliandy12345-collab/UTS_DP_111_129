{
NIM : 251401111
NIM : 251401129
}
uses crt;

var
    (* deklarasikan variabel yang diperlukan *)
  tingkat, rahasia, tebak, i, batas, skor: integer;

begin
  clrscr;
   (* Tampilkan pilihan tingkat kesulitan *)

  writeln('=== PERMAINAN TEBAK ANGKA BERHADIAH ===');
  writeln('Pilih tingkat kesulitan:');
  writeln('1. Mudah     (1 - 10)');
  writeln('2. Sedang    (1 - 50)');
  writeln('3. Sulit     (1 - 100)');

  (* Input tingkat kesulitan dan validasi agar hanya 1, 2, atau 3 yang diterima *)

  write('Masukkan pilihan (1,2,3): ');
  readln(tingkat);
  

  case tingkat of
    1: batas := 10;
    2: batas := 50;
    3: batas := 100;
  else
    begin
      writeln('Pilihan tidak valid! Program dihentikan.');
      halt;
    end;
  end;

  (* Tentukan batas angka sesuai tingkat kesulitan menggunakan operasi kondisi *)

  writeln;

  (* Input angka rahasia dari pemain 1 dan pastikan berada dalam rentang yang sesuai *)


  writeln('=== Pemain 1 ===');
  write('Masukkan angka rahasia (1 - ', batas, '): ');
  readln(rahasia);

  if (rahasia < 1) or (rahasia > batas) then
  begin
    writeln('Angka tidak sesuai batas yang ditentukan.');
    halt;
  end;

  clrscr;
  writeln('=== Pemain 2 ===');
  writeln('Kamu punya 5 kesempatan untuk menebak angka 1 - ', batas, '.');
  writeln;

  skor := 0;
  (* Gunakan perulangan untuk proses tebakan pemain 2 *)

  for i := 1 to 5 do
  begin
    write('Tebakan ke-', i, ': ');
    readln(tebak);

    (* Input tebakan dan validasi agar berada dalam rentang yang benar *)

    if (tebak < 1) or (tebak > batas) then
    begin
      writeln('Tebakan di luar batas! Coba lagi.');
      writeln('Sisa kesempatan: ', 5 - i);
      continue;
    end;
(* Bandingkan tebakan dengan angka rahasia *)
        (* Jika tebakan terlalu kecil, tampilkan pesan “Terlalu kecil!”*)

    if tebak < rahasia then
      writeln('Terlalu kecil!')

       (* Jika tebakan terlalu besar, tampilkan pesan “Terlalu besar!” *)

    else if tebak > rahasia then
      writeln('Terlalu besar!')
    else

     (* Jika tebakan benar, hitung skor berdasarkan sisa kesempatan dan tampilkan pesan kemenangan *)

    begin
      case i of
        1: skor := 100;
        2: skor := 80;
        3: skor := 60;
        4: skor := 40;
        5: skor := 20;
      end;
      
      writeln('Benar! Skor kamu: ', skor);

      (* Kurangi jumlah kesempatan setiap kali salah menebak *)

      writeln('Sisa kesempatan: ', 5 - i);
      break;
    end;
    writeln('Sisa kesempatan: ', 5 - i);
  end;

  if skor = 0 then
  begin
  
   (* Jika kesempatan habis, tampilkan pesan kekalahan dan angka rahasia *)

    writeln;
    writeln('Kesempatan habis!');
    writeln('Jawabannya adalah ', rahasia, '.');
  end;

  writeln;
  writeln('Terima kasih telah bermain!');
  readln;
end.