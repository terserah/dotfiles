# Opsi styling PDF untuk MdToPdf.
# Disamakan dengan perilaku LazyVim Arch lama:
# header.tex Arch memakai inline-code 9pt dan code-block 9pt.
{
  # "flat" = background gelap tanpa border; "rounded" = sudut rounded + border tipis.
  codeBoxStyle = "flat";

  # Ukuran font code block di PDF (pt), line-height otomatis +2.
  codeFontSize = 9;

  # Ukuran font inline code (`...`) di PDF. Arch lama: 9.
  inlineCodeFontSize = 9;

  # Warna background inline code (`...`) di PDF (HTML hex tanpa #); null = tanpa background.
  inlineCodeBackground = "E6E8F0";

  # Nomor baris di code block.
  codeLineNumbers = true;

  # Baris kode panjang dipatahkan otomatis di PDF.
  codeWrapLongLines = true;

  # Gambar tetap di urutan teks; kalau tidak cukup, pindah ke halaman berikutnya.
  keepImagesInOrder = true;

  # Font PDF. Arch lama: mainfont=Inter, monofont=Droid Sans Mono.
  # Di NixOS ini dipakai JetBrainsMono Nerd Font karena sudah terpasang
  # di modules/nixos/fonts.nix. Ganti ke "Droid Sans Mono" bila font
  # tersebut sudah ditambahkan ke fonts.packages.
  pdfMainFont = "Inter";
  pdfMonoFont = "JetBrainsMono Nerd Font";

  # Geometri halaman.
  pdfGeometry = "a4paper";
  pdfMargin = "2.5cm";
  pdfFontSize = "11pt";
  pdfLineStretch = "1.15";

  # Kedalaman daftar isi saat frontmatter `toc: true`.
  tocDepth = 2;
}
