-- section-break.lua — Setiap seksi level 2 mulai di halaman baru
-- (kecuali seksi pertama) + menandai header berjalan secara eksplisit.
-- Dimuat HANYA bila frontmatter meminta (section-break: true).
-- Lihat: md-to-pdf/default.nix
--
-- CATATAN: \markboth eksplisit diperlukan karena paket bookmark (yang
-- dimuat template pandoc) menetralkan jalur \sectionmark standar,
-- sehingga tanpa ini header macet di judul daftar isi. Tandai manual
-- membuat header kebal terhadap paket apa pun.
local first = true

-- Amankan karakter khusus LaTeX pada judul seksi.
local function tex_escape(s)
  s = s:gsub('\\', '\\textbackslash{}')
  s = s:gsub('([&%%$#_{}])', '\\%1')
  s = s:gsub('~', '\\textasciitilde{}')
  s = s:gsub('%^', '\\textasciicircum{}')
  return s
end

function Header(el)
  if el.level == 2 then
    local title = tex_escape(pandoc.utils.stringify(el.content))
    local mark = pandoc.RawBlock('latex', '\\markboth{' .. title .. '}{}')
    if first then
      first = false
      return { mark, el }
    else
      return { pandoc.RawBlock('latex', '\\newpage'), mark, el }
    end
  end
end
