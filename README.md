# eval-inline-lua-block.nvim

Evaluate `{{lua: ...}}` blocks inline in your buffer. Place your cursor inside a block and trigger the evaluation to replace it with the result.

Supports multiline blocks.

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  dir = "~/repos/eval-inline-lua-block.nvim",
  opts = {
    keymap = "<F3>", -- default, set to false to disable
  },
}
```

## Usage

Write a block like:

```
Today is {{lua: os.date("%Y-%m-%d")}}
```

Place your cursor inside the `{{ }}` and press `<F3>` (or run `:EvalInlineLua`). The block is replaced with the evaluated result.

## Configuration

```lua
require("eval-inline-lua-block").setup({
  keymap = "<F3>", -- set to false to disable the default keymap
})
```
