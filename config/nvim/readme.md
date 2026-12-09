# Neovim Configuration

## Lua

### Neovim Environment

If you want autocompletion for certain plugins then add the
plugin name inside `plugin_spec_names` of `lua_ls.lua` file.

## Adding a new language

Make sure to add language related stuff in:

1. `lsp/init.lua`: for installing lsp, linter, and formatter and configuring
   lsp.
2. `autocompletion.lua`: for snippet configuration.
3. `lint.lua`: for linter configuration.
4. `conform.lua`: for formatter configuration to be used for certain filetypes.
5. `treesitter.lua`: for syntax highlighting, code navigation, etc.

## Debugging Tips

To check who is setting a value for `vim.option.x` use each of the
following line in order:

```vim
:set filetype?
:setlocal conceallevel?
:verbose setlocal conceallevel?
```
