-- Leaving insert mode switches the keyboard to English, so normal-mode commands work right away;
-- entering insert mode again restores the layout that was used there (via libxkbswitch)
return {
  'ivanesmantovich/xkbswitch.nvim',
  event = 'VeryLazy',
  config = function()
    require('xkbswitch').setup()
  end,
}
