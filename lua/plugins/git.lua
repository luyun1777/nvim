return {
  {
    'lewis6991/gitsigns.nvim',
    enabled = vim.fn.executable('git') == 1,
    cmd = 'Gitsigns',
    event = { 'BufRead', 'BufNewFile' },
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
      preview_config = { border = 'rounded' },
      -- current_line_blame = true,
      on_attach = function(bufnr)
        local gs = require('gitsigns')

        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buf = bufnr, desc = desc })
        end

        map('n', ']h', function()
          if vim.wo.diff then
            vim.cmd.normal({ ']c', bang = true })
          else
            gs.nav_hunk('next')
          end
        end, 'Next Hunk')
        map('n', '[h', function()
          if vim.wo.diff then
            vim.cmd.normal({ '[c', bang = true })
          else
            gs.nav_hunk('prev')
          end
        end, 'Prev Hunk')
        -- stylua: ignore start
        map('n', ']H', function() gs.nav_hunk('last') end, 'Last Hunk')
        map('n', '[H', function() gs.nav_hunk('first') end, 'First Hunk')
        map({ 'n', 'x' }, '<Leader>gr', gs.reset_hunk, 'Reset hunk')
        map({ 'n', 'x' }, '<Leader>ghr', gs.reset_hunk, 'Reset Hunk')
        map({ 'n', 'x' }, '<Leader>ghs', gs.stage_hunk, 'Stage Hunk')
        map('n', '<Leader>gR', gs.reset_buffer, 'Reset Buffer')
        map('n', '<Leader>ghR', gs.reset_buffer, 'Reset Buffer')
        map('n', '<Leader>ghS', gs.stage_buffer, 'Stage Buffer')
        map('n', '<Leader>ghp', gs.preview_hunk_inline, 'Preview Hunk Inline')
        map('n', '<Leader>ghb', function() gs.blame_line({ full = true }) end, 'Blame Line')
        map("n", "<leader>ghB", gs.blame, "Blame Buffer")
        map('n', '<Leader>ghl', gs.toggle_current_line_blame, 'Toggle Current Line Blame')
        map('n', '<Leader>ghd', gs.diffthis, 'Diff This')
        map('n', '<Leader>ghD', function() gs.diffthis('~') end, 'Diff This ~')
        map({ 'o', 'x' }, 'ih', gs.select_hunk, 'Select Hunk')
        -- stylua: ignore end
      end,
    },
  },
}
