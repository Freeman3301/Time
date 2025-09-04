-- init.lua
require('packer').startup(function(use)
    use 'wbthomason/packer.nvim' -- Сам Packer
    use { 'nvim-treesitter/nvim-treesitter', run = ':TSUpdate' } -- Подсветка синтаксиса
    use {
        'nvim-lualine/lualine.nvim',        -- Статусная строка
        requires = { 'nvim-tree/nvim-web-devicons', opt = true } -- Иконки (опционально)
    }
      
    use {
        'nvim-tree/nvim-tree.lua',          -- Файловый менеджер
        requires = { 'nvim-tree/nvim-web-devicons' } -- Иконки для дерева
    }

    use {
        'romgrk/barbar.nvim',                -- Буферы
        requires = 'kyazdani42/nvim-web-devicons',
    }

    use 'kyazdani42/nvim-web-devicons' -- Иконки

    use { 'nvim-telescope/telescope.nvim', requires = { {'nvim-lua/plenary.nvim'} } } -- Поиск


    use 'windwp/nvim-autopairs' -- Автозакрытие скобок
    use 'neovim/nvim-lspconfig' -- LSP-серверы
    use 'hrsh7th/nvim-cmp' -- Автодополнение
    use 'hrsh7th/cmp-nvim-lsp' -- Интеграция с LSP
    use 'L3MON4D3/LuaSnip'           -- Сниппеты
    use 'saadparwaiz1/cmp_luasnip'   -- Источник сниппетов для nvim-cmp
    use 'folke/tokyonight.nvim' -- Tokyonight Тема
    use { 'dracula/vim', as = 'drakula' } -- Drakula Тема
    use 'EdenEast/nightfox.nvim' -- NightFox Тема
    use { 'catppuccin/nvim', as = 'catppuccin' } -- Catppuccin Тема

    -- Markdown Preview
    use({
        "iamcco/markdown-preview.nvim",
        run = function() vim.fn["mkdp#util#install"]() end,
    })

end)

-- Автодополнение
local lspconfig = require('lspconfig')

lspconfig.pyright.setup{} -- Для Python

lspconfig.clangd.setup{
    cmd = { "clangd", "--background-index" },
    filetypes = { "cpp", "c", "objc", "objcpp" },
}


-- Настройка LSP для Lua с использованием sumneko_lua
--lspconfig.lua_ls.setup {
--  settings = {
--    Lua = {
--      diagnostics = {
--        globals = {'vim'},  -- Чтобы игнорировать предупреждения для глобальной переменной 'vim'
--      },
--    },
--  },
--}

-- Настройка LSP для Go с использованием gopls
lspconfig.gopls.setup {
    settings = {
      gopls = {
        analyses = {
          unusedparams = true,  -- Включаем анализ неиспользуемых параметров
        },
        staticcheck = true,    -- Включаем статическую проверку
      },
    },
}




-- Настройка автодополнения
local cmp = require'cmp'
cmp.setup {
  snippet = {
    expand = function(args)
      require'luasnip'.lsp_expand(args.body) -- Для LuaSnip
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
}




-- Подсветка синтаксиса

require'nvim-treesitter.configs'.setup {
    ensure_installed = { "cpp", "c", "python", "lua", "go" }, -- Автоматически установить поддержку C и C++
    highlight = {
      enable = true,              -- Включить подсветку синтаксиса
      additional_vim_regex_highlighting = false,
    },
}


-- LuaLine
require('lualine').setup {
    options = {
      theme = 'catppuccin',                 -- Тема статусной строки (измените по желанию)
      section_separators = ' ',           -- Разделители секций
      component_separators = '|',        -- Разделители компонентов
    },
    sections = {
      lualine_a = {'mode'},              -- Отображает текущий режим (NORMAL, INSERT и т.д.)
      lualine_b = {'branch', 'diff'},    -- Информация о ветке и изменениях
      lualine_c = {'filename'},          -- Имя текущего файла
      lualine_x = {'encoding', 'fileformat', 'filetype'}, -- Кодировка и формат файла
      lualine_y = {'progress'},          -- Прогресс (строка/колонка)
      lualine_z = {'location'}           -- Текущее положение курсора
    },
}

-- NvimTree
require("nvim-tree").setup({
    open_on_tab = true,
    hijack_netrw = true,
    view = {
      width = 30,                       -- Ширина окна дерева
      side = "left",                    -- Позиция: "left" или "right"
    },
    renderer = {
      icons = {
        show = {
          git = true,                   -- Показывать значки Git
          folder = true,                -- Показывать значки папок
          file = true,                  -- Показывать значки файлов
        },
      },
    },
    git = {
      enable = true,                    -- Включить поддержку Git
      ignore = false,                   -- Игнорировать файлы из .gitignore
    },
    on_attach = function(bufnr)         -- Настройка привязок клавиш
      local api = require("nvim-tree.api")
  
      -- Пример привязок
      local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end
  
      vim.keymap.set("n", "<CR>", api.node.open.edit, opts("Открыть файл"))
      --vim.keymap.set("n", "o", api.node.open.edit, opts("Открыть файл"))
      vim.keymap.set("n", "v", api.node.open.vertical, opts("Открыть в вертикальном сплите"))
      vim.keymap.set("n", "s", api.node.open.horizontal, opts("Открыть в горизонтальном сплите"))
      vim.keymap.set("n", "<C-t>", api.tree.toggle, opts("Открыть/закрыть дерево"))
      vim.keymap.set("i", "<C-t>", api.tree.toggle, opts("Открыть/закрыть дерево"))
    end,
})
vim.keymap.set('n', '<C-t>', function()
    vim.cmd('NvimTreeToggle')
end)
vim.keymap.set('i', '<C-t>', function()
    vim.cmd('NvimTreeToggle')
end)



-- Настройка для BarBar
vim.g.barbar_auto_setup = false  -- Отключаем автоматическую настройку плагина

require'barbar'.setup {
  -- Настройки отображения вкладок
  animation = true,               -- Анимация переключения вкладок
  auto_hide = false,              -- Скрывать панель вкладок, если вкладок меньше одного
  sidebar_filetypes = {           -- Файлы для боковой панели
    NvimTree = true,
    undotree = true,
  },
  -- Включаем иконки для буферов
  icons = {
    filetype = {                  -- Иконки для типов файлов
      enabled = true,              -- Включить иконки типов файлов
      custom_colors = false,       -- Отключить пользовательские цвета
    },
    -- Цвета для активных и неактивных буферов
    inactive = {
      filename = {                 -- Цвет для имени файла на неактивных буферах
        fg = '#7a7a7a',
      },
    },
  },
  -- Дополнительные параметры для поведения
  focus_on_mouse_hover = true,     -- Фокусироваться на буфере при наведении мыши
  clickable = true,                -- Клик на вкладке для переключения
}

  

--Telescope
local telescope = require('telescope')

telescope.setup{
  defaults = {
    mappings = {
      i = { ["<C-n>"] = require('telescope.actions').cycle_history_next },
      n = { ["<C-p>"] = require('telescope.actions').cycle_history_prev },
    },
  }
}

vim.keymap.set('n', '<leader>ff', ':Telescope find_files<CR>', { noremap = true }) -- Поиск файлов
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>', { noremap = true })  -- Глобальный поиск текста
vim.keymap.set('n', '<leader>fb', ':Telescope buffers<CR>', { noremap = true })   -- Открытые буферы
vim.keymap.set('n', '<leader>fh', ':Telescope help_tags<CR>', { noremap = true }) -- Справка


--Autopairs
require('nvim-autopairs').setup({
  check_ts = true, -- Использовать Treesitter для проверки контекста
  fast_wrap = {},  -- Быстрое оборачивание
})

-- MarkdownPreview

vim.g.mkdp_auto_start = 1  -- Автоматически запускать предпросмотр при открытии Markdown файла
vim.g.mkdp_auto_close = 1  -- Автоматически закрывать предпросмотр при выходе из Neovim
vim.g.mkdp_refresh_slow = 0  -- Обновлять предпросмотр только при сохранении файла
vim.g.mkdp_browser = 'firefox'  -- Указать браузер для предпросмотра (по умолчанию используется системный браузер)




  
-- Общие настройки
vim.opt.number = true             -- Показывать номера строк
vim.opt.relativenumber = false    -- Относительные номера строк
vim.opt.expandtab = true          -- Преобразовать табуляцию в пробелы
vim.opt.tabstop = 4               -- Размер табуляции
vim.opt.shiftwidth = 4            -- Ширина отступа
vim.opt.wrap = true              -- Не переносить строки
vim.opt.mouse = 'a'               -- Включить мышь
vim.opt.clipboard = "unnamedplus" -- Системный буфер обмена

vim.keymap.set('n', '<C-w>', function()
    vim.cmd('w')
end)


vim.keymap.set('n', '<C-z>', function()
    vim.cmd('undo')
end)

vim.keymap.set('n', '<C-y>', function()
    vim.cmd('redo')
end)

vim.keymap.set('i', '<C-z>', function()
    vim.cmd('undo')
end)

vim.keymap.set('i', '<C-y>', function()
    vim.cmd('redo')
end)

vim.keymap.set('n', '<A-1>', function()
    vim.cmd('BufferGoto 1')
end)

vim.keymap.set('n', '<A-2>', function()
    vim.cmd('BufferGoto 2')
end)

vim.keymap.set('n', '<A-3>', function()
    vim.cmd('BufferGoto 3')
end)

vim.keymap.set('n', '<A-4>', function()
    vim.cmd('BufferGoto 4')
end)

vim.keymap.set('n', '<A-h>', function()
    vim.cmd('BufferPrevious')
end)

vim.keymap.set('n', '<A-l>', function()
    vim.cmd('BufferNext')
end)

vim.keymap.set('n', '<A-q>', function()
    vim.cmd('BufferDelete')
end)



-- Стрелочки Блеать


-- Настройка Shift + Стрелок для выделения текста
vim.keymap.set('n', '<S-Up>', 'v<Up>', { noremap = true })     -- Выделение вверх
vim.keymap.set('n', '<S-Down>', 'v<Down>', { noremap = true }) -- Выделение вниз
vim.keymap.set('n', '<S-Left>', 'v<Left>', { noremap = true }) -- Выделение влево
vim.keymap.set('n', '<S-Right>', 'v<Right>', { noremap = true }) -- Выделение вправо

-- Для визуального режима
vim.keymap.set('v', '<S-Up>', '<Up>', { noremap = true })      -- Движение вверх
vim.keymap.set('v', '<S-Down>', '<Down>', { noremap = true })  -- Движение вниз
vim.keymap.set('v', '<S-Left>', '<Left>', { noremap = true })  -- Движение влево
vim.keymap.set('v', '<S-Right>', '<Right>', { noremap = true }) -- Движение вправо


-- Настройка Shift + hjkl для выделения текста
vim.keymap.set('n', '<S-h>', 'v<Left>', { noremap = true })  -- Выделение влево
vim.keymap.set('n', '<S-l>', 'v<Right>', { noremap = true }) -- Выделение вправо
vim.keymap.set('n', '<S-k>', 'v<Up>', { noremap = true })    -- Выделение вверх
vim.keymap.set('n', '<S-j>', 'v<Down>', { noremap = true })  -- Выделение вниз

-- Для визуального режима
vim.keymap.set('v', '<S-h>', '<Left>', { noremap = true })  -- Движение влево
vim.keymap.set('v', '<S-l>', '<Right>', { noremap = true }) -- Движение вправо
vim.keymap.set('v', '<S-k>', '<Up>', { noremap = true })    -- Движение вверх
vim.keymap.set('v', '<S-j>', '<Down>', { noremap = true })  -- Движение вниз



  
-- Тема
vim.cmd('colorscheme catppuccin') -- Установить цветовую схему
