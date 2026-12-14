{ config, pkgs, ... }:
let
  pdfCfg = import ./config.nix;

  codeLineNumberOptions =
    if pdfCfg.codeLineNumbers then "numbers=left,numbersep=8pt" else "numbers=none";

  codeWrapOptions =
    if pdfCfg.codeWrapLongLines then
      ",breaklines,breakanywhere,breaknonspaceingroup,breakanywheresymbolpre={}"
    else
      "";

  imagePlacement =
    if pdfCfg.keepImagesInOrder then
      ''
        \usepackage{float}
        \floatplacement{figure}{H}
      ''
    else
      "";

  # Header LaTeX untuk background inline code (`...`).
  inlineCodePreamble =
    if pdfCfg.inlineCodeBackground == null then
      ""
    else
      ''
        \usepackage{luacolor}
        \usepackage{lua-ul}
        \definecolor{InlineCodeBg}{HTML}{${pdfCfg.inlineCodeBackground}}
      '';

  inlineCodeCommand =
    if pdfCfg.inlineCodeBackground == null then
      ''
        \renewcommand{\texttt}[1]{{\fontsize{${toString pdfCfg.inlineCodeFontSize}}{${toString (pdfCfg.inlineCodeFontSize + 2)}}\selectfont\ttfamily #1}}
      ''
    else
      ''
        \renewcommand{\texttt}[1]{{\fontsize{${toString pdfCfg.inlineCodeFontSize}}{${toString (pdfCfg.inlineCodeFontSize + 2)}}\selectfont\ttfamily\hyphenchar\font=-1 \highLight[InlineCodeBg]{#1}}}
      '';

  codeBoxLeftPadding = if pdfCfg.codeLineNumbers then "20pt" else "6pt";

  codeBoxOptions =
    if pdfCfg.codeBoxStyle == "rounded" then
      ''
        colback=CodeBg,
        colframe=gray!45,
        boxrule=0.4pt,
        arc=3pt,
      ''
    else
      ''
        colback=CodeBg,
        colframe=CodeBg,
        boxrule=0pt,
        arc=0pt,
      '';

  # Header dasar code-block (Tokyo Night). Dibangun saat build supaya
  # opsi di config.nix langsung tercermin, tanpa file temp saat runtime.
  # Isinya disamakan dengan header.tex Arch lama.
  headerBase = pkgs.writeText "md-to-pdf-header.tex" ''
    \usepackage{tcolorbox}
    \usepackage{etoolbox}
    \usepackage{fvextra}
    \tcbuselibrary{breakable}

    % Pandoc hanya mendefinisikan environment kode kalau ada code block.
    \ifdefined\Highlighting\else
      \DefineVerbatimEnvironment{Highlighting}{Verbatim}{commandchars=\\\{\}}
    \fi
    \ifdefined\Shaded\else
      \newenvironment{Shaded}{}{}
    \fi

    ${imagePlacement}
    ${inlineCodePreamble}
    \definecolor{CodeBg}{HTML}{1A1B26}
    \definecolor{CodeFg}{HTML}{C0CAF5}
    \definecolor{CodeComment}{HTML}{565F89}
    \definecolor{CodeRed}{HTML}{F7768E}
    \definecolor{CodeGreen}{HTML}{9ECE6A}
    \definecolor{CodeYellow}{HTML}{E0AF68}
    \definecolor{CodeBlue}{HTML}{7AA2F7}
    \definecolor{CodeMagenta}{HTML}{BB9AF7}
    \definecolor{CodeCyan}{HTML}{7DCFFF}
    \definecolor{CodeOrange}{HTML}{FF9E64}

    \AtBeginEnvironment{Highlighting}{\fontsize{${toString pdfCfg.codeFontSize}}{${toString (pdfCfg.codeFontSize + 2)}}\selectfont\color{CodeFg}}

    % Inline code (`...`): font code + background tipis, tetap bisa wrap.
    ${inlineCodeCommand}

    \RecustomVerbatimEnvironment{Highlighting}{Verbatim}{commandchars=\\\{\},${codeLineNumberOptions},fontsize=\fontsize{${toString pdfCfg.codeFontSize}}{${toString (pdfCfg.codeFontSize + 2)}}\selectfont${codeWrapOptions}}
    \renewcommand{\theFancyVerbLine}{\rmfamily\tiny\textcolor{CodeComment}{\arabic{FancyVerbLine}}}

    \def\AlertTok#1{\textcolor{CodeRed}{\textbf{#1}}}
    \def\AnnotationTok#1{\textcolor{CodeComment}{\textbf{\textit{#1}}}}
    \def\AttributeTok#1{\textcolor{CodeYellow}{#1}}
    \def\BaseNTok#1{\textcolor{CodeOrange}{#1}}
    \def\BuiltInTok#1{\textcolor{CodeCyan}{#1}}
    \def\CharTok#1{\textcolor{CodeGreen}{#1}}
    \def\CommentTok#1{\textcolor{CodeComment}{\textit{#1}}}
    \def\CommentVarTok#1{\textcolor{CodeComment}{\textbf{\textit{#1}}}}
    \def\ConstantTok#1{\textcolor{CodeOrange}{#1}}
    \def\ControlFlowTok#1{\textcolor{CodeMagenta}{\textbf{#1}}}
    \def\DataTypeTok#1{\textcolor{CodeCyan}{#1}}
    \def\DecValTok#1{\textcolor{CodeOrange}{#1}}
    \def\DocumentationTok#1{\textcolor{CodeComment}{\textit{#1}}}
    \def\ErrorTok#1{\textcolor{CodeRed}{\textbf{#1}}}
    \def\ExtensionTok#1{\textcolor{CodeCyan}{#1}}
    \def\FloatTok#1{\textcolor{CodeOrange}{#1}}
    \def\FunctionTok#1{\textcolor{CodeBlue}{#1}}
    \def\ImportTok#1{\textcolor{CodeMagenta}{#1}}
    \def\InformationTok#1{\textcolor{CodeCyan}{#1}}
    \def\KeywordTok#1{\textcolor{CodeMagenta}{\textbf{#1}}}
    \def\NormalTok#1{\textcolor{CodeFg}{#1}}
    \def\OperatorTok#1{\textcolor{CodeCyan}{#1}}
    \def\OtherTok#1{\textcolor{CodeFg}{#1}}
    \def\PreprocessorTok#1{\textcolor{CodeMagenta}{#1}}
    \def\RegionMarkerTok#1{\textcolor{CodeComment}{#1}}
    \def\SpecialCharTok#1{\textcolor{CodeYellow}{#1}}
    \def\SpecialStringTok#1{\textcolor{CodeGreen}{#1}}
    \def\StringTok#1{\textcolor{CodeGreen}{#1}}
    \def\VariableTok#1{\textcolor{CodeFg}{#1}}
    \def\VerbatimStringTok#1{\textcolor{CodeGreen}{#1}}
    \def\WarningTok#1{\textcolor{CodeYellow}{\textbf{#1}}}

    \renewenvironment{Shaded}
      {\begin{tcolorbox}[
         breakable,
         ${codeBoxOptions}left=${codeBoxLeftPadding}, right=6pt, top=5pt, bottom=5pt,
       ]}
      {\end{tcolorbox}}
  '';

  breakableFilter = ./filters/breakable-inline-code.lua;
  sectionBreakFilter = ./filters/section-break.lua;
  presentationTex = ./templates/presentation.tex;
in
{
  # Dipakai keymap <leader>mp. Pakai list argumen supaya tidak lewat shell.
  # Logika frontmatter diport 1:1 dari Arch (md-to-pdf.lua lama):
  # `toc: true`, `section-break: true`, `running-header: true`,
  # plus `header-left/right` dan `footer-center`.
  programs.nixvim.userCommands.MdToPdf = {
    command = config.lib.nixvim.mkRaw ''
      function()
        local function notify(msg, level)
          vim.notify(msg, level or vim.log.levels.INFO, { title = "MdToPdf" })
        end

        local file = vim.api.nvim_buf_get_name(0)
        if file == "" then
          notify("Simpan file dulu sebelum convert ke PDF", vim.log.levels.WARN)
          return
        end

        local ext = vim.fn.fnamemodify(file, ":e"):lower()
        if ext ~= "md" and ext ~= "markdown" then
          notify("File ini bukan Markdown", vim.log.levels.WARN)
          return
        end

        for _, bin in ipairs({ "pandoc", "lualatex" }) do
          if vim.fn.executable(bin) == 0 then
            notify(("`%s` tidak ditemukan. Install dulu dependensinya."):format(bin), vim.log.levels.ERROR)
            return
          end
        end

        -- Pastikan versi terbaru di buffer ikut ter-convert.
        if vim.bo.modified then
          local saved, err = pcall(vim.cmd, "silent write")
          if not saved then
            notify("Gagal menyimpan file: " .. tostring(err), vim.log.levels.ERROR)
            return
          end
        end

        local out = vim.fn.fnamemodify(file, ":r") .. ".pdf"
        local dir = vim.fn.fnamemodify(file, ":p:h")

        -- Fitur presentasi opsional via frontmatter YAML (toc, section-break,
        -- running-header). Tanpa kunci ini, perilaku sama seperti sebelumnya.
        local function frontmatter_opt(key)
          -- Tanda '-' dkk adalah karakter magis di pola Lua; amankan dulu.
          local pat = "^%s*" .. key:gsub("(%W)", "%%%1") .. "%s*:%s*true%s*$"
          local lines = vim.api.nvim_buf_get_lines(0, 0, 40, false)
          if lines[1] == nil or lines[1]:match("^%s*%-%-%-%s*$") == nil then
            return false
          end
          for i = 2, #lines do
            local line = lines[i]
            if line:match("^%s*%-%-%-%s*$") or line:match("^%.%.%.%s*$") then
              break
            end
            if line:match(pat) then
              return true
            end
          end
          return false
        end

        local want_toc = frontmatter_opt("toc")
        local want_break = frontmatter_opt("section-break")
        local want_header = frontmatter_opt("running-header")

        -- Isi header/footer dari frontmatter (header-left, header-right,
        -- footer-center). Placeholder: {section} = judul seksi berjalan,
        -- {title} = judul dokumen, {page} = nomor halaman. Bawaan:
        -- kiri "{section}", kanan "{title}", tengah "{page}".
        local function frontmatter_str(key)
          local pat = "^%s*" .. key:gsub("(%W)", "%%%1") .. "%s*:%s*(.-)%s*$"
          local lines = vim.api.nvim_buf_get_lines(0, 0, 40, false)
          if lines[1] == nil or lines[1]:match("^%s*%-%-%-%s*$") == nil then
            return nil
          end
          for i = 2, #lines do
            local line = lines[i]
            if line:match("^%s*%-%-%-%s*$") or line:match("^%.%.%.%s*$") then
              break
            end
            local val = line:match(pat)
            if val ~= nil then
              val = val:gsub("^%s*(.-)%s*$", "%1")
              local q = val:sub(1, 1)
              if (q == '"' or q == "'") and val:sub(-1) == q then
                val = val:sub(2, -2)
              end
              return val
            end
          end
          return nil
        end

        local custom_left = frontmatter_str("header-left")
        local custom_right = frontmatter_str("header-right")
        local custom_foot = frontmatter_str("footer-center")
        if custom_left ~= nil or custom_right ~= nil or custom_foot ~= nil then
          want_header = true -- kunci isi berarti minta header tampil
        end

        local function tex_escape(s)
          s = s:gsub("\\", "\\textbackslash{}")
          s = s:gsub("([&%%$#_{}])", "\\%1")
          s = s:gsub("~", "\\textasciitilde{}")
          s = s:gsub("%^", "\\textasciicircum{}")
          return s
        end

        local PLACEHOLDER = {
          section = "\\nouppercase{\\leftmark}",
          title = "\\@cleanmtitle",
          page = "\\thepage",
        }

        local function render_header(val, fallback)
          val = val or fallback
          local parts, pos = {}, 1
          while true do
            local s, e, name = val:find("{([^{}]*)}", pos)
            if not s then
              parts[#parts + 1] = tex_escape(val:sub(pos))
              break
            end
            if s > pos then
              parts[#parts + 1] = tex_escape(val:sub(pos, s - 1))
            end
            parts[#parts + 1] = PLACEHOLDER[name] or tex_escape("{" .. name .. "}")
            pos = e + 1
          end
          return table.concat(parts)
        end

        local args = {
          "pandoc",
          file,
          "-o",
          out,
          "--pdf-engine=lualatex",
          "--lua-filter=${breakableFilter}",
          "--resource-path=" .. dir,
          "-H",
          "${headerBase}",
          "-V",
          "geometry:${pdfCfg.pdfGeometry}",
          "-V",
          "geometry:margin=${pdfCfg.pdfMargin}",
          "-V",
          "fontsize=${pdfCfg.pdfFontSize}",
          "-V",
          "linestretch=${pdfCfg.pdfLineStretch}",
          "-V",
          "mainfont=${pdfCfg.pdfMainFont}",
          "-V",
          "monofont=${pdfCfg.pdfMonoFont}",
          "-V",
          "colorlinks=true",
        }

        local extras = {}
        if want_toc then
          vim.list_extend(args, { "--toc", "--toc-depth=${toString pdfCfg.tocDepth}" })
          extras[#extras + 1] = "daftar isi"
        end
        if want_break then
          args[#args + 1] = "--lua-filter=${sectionBreakFilter}"
          extras[#extras + 1] = "page-break per seksi"
        end
        local override_tex = nil
        if want_header then
          vim.list_extend(args, { "-H", "${presentationTex}" })
          extras[#extras + 1] = "header/footer"
          -- Timpa isi header/footer bila frontmatter mengaturnya.
          if custom_left ~= nil or custom_right ~= nil or custom_foot ~= nil then
            override_tex = vim.fn.tempname() .. "-md-headers.tex"
            local L = render_header(custom_left, "{section}")
            local R = render_header(custom_right, "{title}")
            local F = render_header(custom_foot, "{page}")
            vim.fn.writefile({
              "% Override header/footer dari frontmatter (dibuat otomatis).",
              "\\makeatletter",
              "\\fancyhead[L]{\\small\\textsc{" .. L .. "}}",
              "\\fancyhead[R]{\\small\\textsc{" .. R .. "}}",
              "\\fancyfoot[C]{" .. F .. "}",
              "\\makeatother",
            }, override_tex)
            vim.list_extend(args, { "-H", override_tex })
            extras[#extras + 1] = "header kustom"
          end
        end

        local result = vim.system(args, { text = true }):wait()
        if override_tex ~= nil then
          vim.fn.delete(override_tex)
        end

        if result.code == 0 then
          local msg = "PDF dibuat: " .. out
          if #extras > 0 then
            msg = msg .. " (+" .. table.concat(extras, ", ") .. ")"
          end
          notify(msg)
        else
          local err = (result.stderr or ""):gsub("%s+$", "")
          if err == "" then
            err = (result.stdout or ""):gsub("%s+$", "")
          end
          notify("Gagal membuat PDF:\n" .. err, vim.log.levels.ERROR)
        end
      end
    '';
    desc = "Convert current Markdown file to PDF";
  };
}
