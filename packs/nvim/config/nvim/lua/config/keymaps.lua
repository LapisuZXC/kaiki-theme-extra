-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open an image in the default viewer (xdg-open).
-- The current buffer is used when it is an image; otherwise the path under the
-- cursor (a plain link ![](img.png) or a wiki link ![[img.png]]).
local image_extensions = { "png", "jpg", "jpeg", "gif", "webp", "bmp", "svg", "tiff", "tif", "avif", "heic", "ico" }

local function is_image(path)
  return vim.tbl_contains(image_extensions, vim.fn.fnamemodify(path, ":e"):lower())
end

-- Looks an image up by name or relative path: next to the file, then in the cwd
local function resolve_image(name, buf_path)
  -- Not vim.fn.expand(): it would also expand %, # and wildcards in the name.
  name = vim.fs.normalize(name)
  if name:sub(1, 1) == "/" then
    return vim.uv.fs_stat(name) and name or nil
  end
  local dirs = { vim.fn.fnamemodify(buf_path ~= "" and buf_path or ".", ":p:h"), vim.fn.getcwd() }
  for _, dir in ipairs(dirs) do
    local candidate = vim.fs.normalize(dir .. "/" .. name)
    if vim.uv.fs_stat(candidate) then
      return candidate
    end
  end
  return nil
end

local function open_image()
  local buf_path = vim.api.nvim_buf_get_name(0)
  local path
  if buf_path ~= "" and is_image(buf_path) then
    path = vim.fn.fnamemodify(buf_path, ":p")
  else
    local cfile = vim.fn.expand("<cfile>")
    if cfile == "" or not is_image(cfile) then
      vim.notify("Neither the buffer nor the path under the cursor looks like an image", vim.log.levels.WARN)
      return
    end
    path = resolve_image(cfile, buf_path)
    if not path then
      vim.notify("Image not found: " .. cfile, vim.log.levels.WARN)
      return
    end
  end
  vim.ui.open(path)
end

vim.api.nvim_create_user_command("ImageOpen", open_image, { desc = "Open an image in the default viewer" })
vim.keymap.set("n", "<leader>oi", open_image, { desc = "Open image" })
