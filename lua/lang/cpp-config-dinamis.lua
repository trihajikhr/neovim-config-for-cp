-- lua/lang/cpp.lua

vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()
    -- Fungsi utilitas untuk membersihkan spasi di awal/akhir string
    local function trim_path(path)
      return path:gsub("^%s+", ""):gsub("%s+$", "")
    end

    -- Deteksi OS dan set pemisah path serta ekstensi executable
    local is_windows = vim.loop.os_uname().version:match("Windows")
    local path_sep = is_windows and "\\" or "/"
    local exe_ext = is_windows and ".exe" or ""

    -- >>> Konfigurasi Kompiler dan Flags <<<

    -- [Toggle compiler!] Ganti dengan "clang++" jika Anda ingin pakai Clang
    -- local compiler_name = "g++"
    local compiler_name = "clang++"

    -- Flags untuk Competitive Programming: C++23, dioptimalkan untuk kecepatan kompilasi lokal.
    -- Tanpa -g, -Wall, -O2/-O3 untuk prioritas kompilasi yang super cepat.
    local compiler_flags = "-std=c++23"

    -- Template perintah kompilasi: <compiler> <flags> "<input_file>" -o "<output_file>"
    -- Digunakan "%%s" karena string.format akan dipanggil dua kali.
    local compile_cmd_template = string.format('%s %s "%%s" -o "%%s"', compiler_name, compiler_flags)

    -- >>>>>>>>>>> WARNING!
    -- JANGAN GUNAKAN F1, SUDAH DIGUNAKAN SECARA DEFAULT UNTUK MENU NEOVIM HELPER!!

    -- F2: Compile only (output ditampilkan di terminal baru)
    vim.keymap.set("n", "<F2>", function()
      vim.cmd("w") -- Simpan file saat ini
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local filepath = trim_path(vim.fn.expand("%:p"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      -- Format perintah kompilasi akhir
      local final_compile_cmd = string.format(compile_cmd_template, filepath, exe_path)

      -- Perintah: pindah direktori, lalu kompilasi di terminal
      local cmd_str = string.format('cd /D "%s" && %s', file_dir, final_compile_cmd)
      vim.fn.jobstart(final_compile_cmd, {
        cwd = file_dir,
        stdout_buffered = true,
        stderr_buffered = true,
        on_exit = function(_, code)
          if code == 0 then
            vim.notify("✅ Compile Success!", vim.log.levels.INFO, { title = "C++ Compiler" })
          else
            vim.notify("❌ Compile Failed! Opening terminal...", vim.log.levels.ERROR, { title = "C++ Compiler" })
            -- Kalau gagal, buka terminal di bawah biar bisa lihat pesan error detail
            vim.cmd(string.format('belowright split | terminal cmd.exe /C "%s"', cmd_str))
          end
        end,
      })
    end, { buffer = true, noremap = true, silent = true, desc = "Compile C++ Only" })

    -- F3: Compile + Run (output ditampilkan di terminal baru)
    vim.keymap.set("n", "<F3>", function()
      vim.cmd("w") -- Simpan file saat ini
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local filepath = trim_path(vim.fn.expand("%:p"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      -- Format perintah kompilasi akhir
      local final_compile_cmd = string.format(compile_cmd_template, filepath, exe_path)

      -- Gabungkan perintah: pindah direktori, kompilasi, lalu jalankan executable di terminal
      local cmd_str = string.format('cd /D "%s" && %s && "%s"', file_dir, final_compile_cmd, exe_path)
      vim.cmd(string.format('belowright split | terminal cmd.exe /C "%s"', cmd_str))
    end, { buffer = true, noremap = true, silent = true, desc = "Compile and Run C++" })

    -- F4: Run only (output ditampilkan di terminal baru)
    vim.keymap.set("n", "<F4>", function()
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      -- Perintah: pindah direktori, lalu jalankan executable di terminal
      local cmd_str = string.format('cd /D "%s" && "%s"', file_dir, exe_path)
      vim.cmd(string.format('belowright split | terminal cmd.exe /C "%s"', cmd_str))
    end, { buffer = true, noremap = true, silent = true, desc = "Run C++ Only" })

    -- F5: Compile + Run dengan input.txt dan output.txt
    vim.keymap.set("n", "<F5>", function()
      vim.cmd("w") -- Simpan file saat ini
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local filepath = trim_path(vim.fn.expand("%:p"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      local project_root = vim.fn.getcwd()
      local input_path = project_root .. path_sep .. "input.txt"
      local output_path = project_root .. path_sep .. "output.txt"

      -- Format perintah kompilasi akhir dengan path file sumber dan target executable
      local final_compile_cmd = string.format(compile_cmd_template, filepath, exe_path)

      -- Gabungkan perintah: pindah direktori, kompilasi, lalu jalankan executable dengan redirect I/O
      local cmd = string.format(
        'cd /D "%s" && %s && "%s" < "%s" > "%s"',
        file_dir,
        final_compile_cmd,
        exe_path,
        input_path,
        output_path
      )

      vim.fn.jobstart({ "cmd.exe", "/C", cmd }, {
        stdout_buffered = true,
        stderr_buffered = true,
        on_exit = function(_, code, _)
          if code ~= 0 then
            vim.notify("❌ Compile atau Run gagal!", vim.log.levels.ERROR, { title = "Build Error" })
            return
          end
          vim.notify("✅ Kompilasi dan Eksekusi Berhasil!", vim.log.levels.INFO)
          -- Refresh output.txt jika sedang dibuka
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            local name = vim.api.nvim_buf_get_name(buf)
            if name:match("output%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end
          end
        end,
      })
    end, { buffer = true, noremap = true, silent = true, desc = "Compile & Run C++ with Input/Output" })

    -- F6: Run executable saja dengan input.txt dan output.txt
    vim.keymap.set("n", "<F6>", function()
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      local project_root = vim.fn.getcwd()
      local input_path = project_root .. path_sep .. "input.txt"
      local output_path = project_root .. path_sep .. "output.txt"

      if vim.fn.filereadable(exe_path) == 0 then
        vim.notify("❌ File executable belum ada! Tekan <F4> dulu untuk kompilasi.", vim.log.levels.ERROR)
        return
      end

      -- Perintah: pindah direktori, lalu jalankan executable dengan redirect I/O
      local cmd = string.format('cd /D "%s" && "%s" < "%s" > "%s"', file_dir, exe_path, input_path, output_path)

      vim.fn.jobstart({ "cmd.exe", "/C", cmd }, {
        stdout_buffered = true,
        stderr_buffered = true,
        on_exit = function(_, code, _)
          if code ~= 0 then
            vim.notify("❌ Gagal Menjalankan File!", vim.log.levels.ERROR, { title = "Run Error" })
            return
          end
          vim.notify("🚀 Program dijalankan!", vim.log.levels.INFO)
          -- Refresh output.txt jika sedang dibuka di buffer lain
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            local name = vim.api.nvim_buf_get_name(buf)
            if name:match("output%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end
          end
        end,
      })
    end, { buffer = true, noremap = true, silent = true, desc = "Run C++ with Input/Output" })

    -- F7: Compile + Run dengan input.txt dan output.txt + debug.txt (cerr output)
    vim.keymap.set("n", "<F7>", function()
      vim.cmd("w") -- Simpan file saat ini
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local filepath = trim_path(vim.fn.expand("%:p"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      local project_root = vim.fn.getcwd()
      local input_path = project_root .. path_sep .. "input.txt"
      local output_path = project_root .. path_sep .. "output.txt"
      local error_path = project_root .. path_sep .. "debug.txt"

      -- Format perintah kompilasi akhir dengan path file sumber dan target executable
      local final_compile_cmd = string.format(compile_cmd_template, filepath, exe_path)

      -- Gabungkan perintah: pindah direktori, kompilasi, lalu jalankan executable dengan redirect I/O
      local cmd = string.format(
        'cd /D "%s" && %s && "%s" < "%s" > "%s" 2> "%s"',
        file_dir,
        final_compile_cmd,
        exe_path,
        input_path,
        output_path,
        error_path
      )

      vim.fn.jobstart({ "cmd.exe", "/C", cmd }, {
        stdout_buffered = true,
        stderr_buffered = true,
        on_exit = function(_, code, _)
          if code ~= 0 then
            vim.notify("❌ Compile atau Run gagal!", vim.log.levels.ERROR, { title = "Build Error" })
            return
          end
          vim.notify("✅ Kompilasi dan Eksekusi Berhasil!", vim.log.levels.INFO)
          -- Refresh output.txt jika sedang dibuka
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            local name = vim.api.nvim_buf_get_name(buf)
            if name:match("output%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end
            -- Refresh debug.txt jika sedang dibuka
            if name:match("debug%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end
          end
        end,
      })
    end, { buffer = true, noremap = true, silent = true, desc = "Compile & Run C++ with Debug" })

    -- F8: Run executable saja dengan input.txt dan output.txt + debug (cerr output)
    vim.keymap.set("n", "<F8>", function()
      local filename = trim_path(vim.fn.expand("%:t:r"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))
      local exe_path = file_dir .. path_sep .. filename .. exe_ext

      local project_root = vim.fn.getcwd()
      local input_path = project_root .. path_sep .. "input.txt"
      local output_path = project_root .. path_sep .. "output.txt"
      local error_path = project_root .. path_sep .. "debug.txt"

      if vim.fn.filereadable(exe_path) == 0 then
        vim.notify("❌ File executable belum ada! Tekan <F3> dulu untuk kompilasi.", vim.log.levels.ERROR)
        return
      end

      -- Perintah: pindah direktori, lalu jalankan executable dengan redirect I/O
      local cmd = string.format(
        'cd /D "%s" && "%s" < "%s" > "%s" 2> "%s"',
        file_dir,
        exe_path,
        input_path,
        output_path,
        error_path
      )

      vim.fn.jobstart({ "cmd.exe", "/C", cmd }, {
        stdout_buffered = true,
        stderr_buffered = true,
        on_exit = function(_, code, _)
          if code ~= 0 then
            vim.notify("❌ Gagal Menjalankan File!", vim.log.levels.ERROR, { title = "Run Error" })
            return
          end
          vim.notify("🚀 Program dijalankan!", vim.log.levels.INFO)
          -- Refresh output.txt jika sedang dibuka di buffer lain
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            local name = vim.api.nvim_buf_get_name(buf)
            if name:match("output%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end

            -- Refresh debug.txt jika sedang dibuka di buffer
            if name:match("debug%.txt$") then
              vim.api.nvim_buf_call(buf, function()
                vim.cmd("checktime")
              end)
            end
          end
        end,
      })
    end, { buffer = true, noremap = true, silent = true, desc = "Run C++ with Input/Output/Debug" })

    -- MODE 1
    -- CMD: CppIOView - Membuka/mengatur jendela untuk input.txt dan output.txt
    vim.api.nvim_create_user_command("CppIOView", function()
      local current = vim.api.nvim_buf_get_name(0)
      local project_root = vim.fn.getcwd()
      local input_file_name = project_root .. path_sep .. "input.txt"
      local output_file_name = project_root .. path_sep .. "output.txt"

      -- Pastikan buffer aktif adalah file C++
      if not current:match("%.cpp$") then
        vim.notify("Bukan file C++", vim.log.levels.INFO)
        return
      end

      -- Helper: cek apakah buffer sudah dibuka
      local function buf_opened(name)
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_get_name(buf):match(name) then
            return true
          end
        end
        return false
      end

      -- Buka jendela vertikal baru untuk input/output
      vim.cmd("vsplit")
      vim.cmd("wincmd l") -- Pindah ke kolom kanan (jendela baru)

      -- Buka input.txt, buat jika belum ada
      if not buf_opened("input%.txt$") then
        vim.cmd("edit " .. input_file_name)
      else
        vim.cmd("b " .. input_file_name)
      end

      -- Split horizontal di jendela kanan untuk output.txt
      vim.cmd("split")
      if not buf_opened("output%.txt$") then
        vim.cmd("edit " .. output_file_name)
      else
        vim.cmd("b " .. output_file_name)
      end

      vim.cmd("wincmd h") -- Kembali ke file utama (jendela paling kiri)
    end, { desc = "Open Input/Output Files for C++" })

    -- >> MODE 2
    -- CMD: CppDebugView - Membuka/mengatur jendela untuk input.txt, output.txt, dan debug.txt
    vim.api.nvim_create_user_command("CppDebugView", function()
      local current = vim.api.nvim_buf_get_name(0)
      local project_root = vim.fn.getcwd()
      local input_file_name = project_root .. path_sep .. "input.txt"
      local output_file_name = project_root .. path_sep .. "output.txt"
      local error_file_name = project_root .. path_sep .. "debug.txt"

      -- Pastikan buffer aktif adalah file C++
      if not current:match("%.cpp$") then
        vim.notify("Bukan file C++", vim.log.levels.INFO)
        return
      end

      -- Helper: cek apakah buffer sudah dibuka
      local function buf_opened(name)
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_get_name(buf):match(name) then
            return true
          end
        end
        return false
      end

      -- Buka jendela vertikal baru untuk input/output
      vim.cmd("vsplit")
      vim.cmd("wincmd l") -- Pindah ke kolom kanan (jendela baru)

      -- Buka input.txt, buat jika belum ada
      if not buf_opened("input%.txt$") then
        vim.cmd("edit " .. input_file_name)
      else
        vim.cmd("b " .. input_file_name)
      end

      -- Split horizontal di jendela kanan untuk output.txt
      vim.cmd("split")
      if not buf_opened("output%.txt$") then
        vim.cmd("edit " .. output_file_name)
      else
        vim.cmd("b " .. output_file_name)
      end

      -- Split horizontal di jendela kanan bawah untuk debug.txt
      vim.cmd("split")
      if not buf_opened("debug%.txt$") then
        vim.cmd("edit " .. error_file_name)
      end

      vim.cmd("wincmd h") -- Kembali ke file utama (jendela paling kiri)
    end, { desc = "Open Input/Output/Debug Files for C++" })

    vim.api.nvim_create_user_command("CppFnMap", function()
      local msg = [[
🎹 C++ Function Keymap

🔹 Standard:
  F2  : Compile only
  F3  : Compile + Run
  F4  : Run only (compiled file required)

🔹 External File:
  F5  : Compile + Run with input.txt & output.txt
  F6  : Run only with input.txt & output.txt

🔹 Debug Helper:
  F7  : Compile + Run with input.txt, output.txt & debug.txt
  F8  : Run only with input.txt, output.txt & debug.txt
  ]]
      vim.notify(msg, vim.log.levels.INFO, { title = "C++ Keymap" })
    end, { desc = "Show C++ Function Key Mappings" })
  end,
})
