return {
  'harpoon2',
  keys = (function()
    local keys = {
      {
        '<leader>ha',
        function()
          require('harpoon'):list():add()
        end,
        desc = 'Harpoon add file',
      },
      {
        '<leader>hm',
        function()
          local harpoon = require('harpoon')
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = 'Harpoon menu',
      },
    }

    for slot = 1, 4 do
      keys[#keys + 1] = {
        '<leader>' .. slot,
        function()
          require('harpoon'):list():select(slot)
        end,
        desc = 'Harpoon slot ' .. slot,
      }
    end

    return keys
  end)(),
  after = function()
    require('harpoon'):setup()
  end,
}
