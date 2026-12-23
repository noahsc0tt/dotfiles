return {
    {
        'saghen/blink.compat',
        -- use v2.* for blink.cmp v1.*
        version = '2.*',
        -- lazy.nvim will automatically load the plugin when it's required by blink.cmp
        lazy = true,
        -- make sure to set opts so that lazy.nvim calls blink.compat's setup
        opts = {},
    },
    {
        'saghen/blink.cmp',
        enabled = true,
        dependencies = { 'rafamadriz/friendly-snippets' },

        -- use a release tag to download pre-built binaries
        version = '1.*',
        -- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
        -- build = 'cargo build --release',
        -- If you use nix, you can build from source using latest nightly rust with:
        -- build = 'nix run .#build-plugin',

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
            -- 'super-tab' for mappings similar to vscode (tab to accept)
            -- 'enter' for enter to accept
            -- 'none' for no mappings
            --
            -- All presets have the following mappings:
            -- C-space: Open menu or open docs if already open
            -- C-n/C-p or Up/Down: Select next/previous item
            -- C-e: Hide menu
            -- C-k: Toggle signature help (if signature.enabled = true)
            --
            -- See :h blink-cmp-config-keymap for defining your own keymap
            keymap = {
                preset = 'none',

                ['<C-S-d>'] = { 'show_documentation', 'hide_documentation' },
                ['<C-Esc>'] = { 'hide', 'fallback' },
                ['<C-c>'] = { 'cancel', 'fallback' },
                ['<C-f>'] = { 'accept', 'fallback' },

                ['<C-l>'] = { 'snippet_forward', 'fallback' },
                ['<C-h>'] = { 'snippet_backward', 'fallback' },

                ['<Up>'] = { 'select_prev', 'fallback' },
                ['<Down>'] = { 'select_next', 'fallback' },
                ['<C-k>'] = { 'select_prev', 'fallback' },
                ['<C-j>'] = { 'show_and_insert_or_accept_single', 'select_next', 'fallback' },

                ['<C-p>'] = { 'scroll_documentation_up', 'fallback' },
                ['<C-n>'] = { 'scroll_documentation_down', 'fallback' },

                ['<C-S-Space>'] = { 'show_signature', 'hide_signature', 'fallback' },
            },

            appearance = {
                nerd_font_variant = 'mono'
            },

            -- (Default) Only show the documentation popup when manually triggered
            completion = {
                keyword = { range = 'full' },
                documentation = { auto_show = false },
                menu = {
                    auto_show = true,
                },
            },

            -- Default list of enabled providers defined so that you can extend it
            -- elsewhere in your config, without redefining it, due to `opts_extend`
            sources = {
                default = { 'lsp', 'path', 'snippets', 'buffer' },
                per_filetype = {
                    sql = { 'snippets', 'lsp', 'dbee', 'dadbod', 'buffer' },
                },
                providers = {
                    dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
                    dbee = {
                        name = "Dbee",
                        module = "cmp-dbee.blink",
                        score_offset = -3,
                    },
                },
            },

            -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
            -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
            -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
            --
            -- See the fuzzy documentation for more information
            fuzzy = { implementation = "prefer_rust_with_warning" },

            signature = { enabled = false },

            cmdline = {
                keymap = { preset = 'inherit' },
                completion = { menu = { auto_show = false } },
            },

            term = {
                enabled = false,
                keymap = { preset = 'inherit' }, -- Inherits from top level `keymap` config when not set
                sources = {},
                completion = {
                    trigger = {
                        show_on_blocked_trigger_characters = {},
                        show_on_x_blocked_trigger_characters = nil, -- Inherits from top level `completion.trigger.show_on_blocked_trigger_characters` config when not set
                    },
                    -- Inherits from top level config options when not set
                    list = {
                        selection = {
                            -- When `true`, will automatically select the first item in the completion list
                            preselect = nil,
                            -- When `true`, inserts the completion item automatically when selecting it
                            auto_insert = nil,
                        },
                    },
                    -- Whether to automatically show the window when new completion items are available
                    menu = { auto_show = nil },
                    -- Displays a preview of the selected item on the current line
                    ghost_text = { enabled = nil },
                }
            }
        },
        opts_extend = { "sources.default" },
    },
    {
        "zacharyeller13/blink-cmp-dbee",
        branch = "feat/blink.cmp",
        dependencies = { { "kndndrj/nvim-dbee" } },
        ft = "sql",
        opts = {},
    },
}
