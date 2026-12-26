local modifiers = { SHIFT = 1, CTRL = 4, CONTROL = 4, ALT = 8, SUPER = 64 }

local function split_keys(keys)
  local modmask = 0
  local key = ""

  for part in string.gmatch(tostring(keys or ""), "[^+]+") do
    local value = part:gsub("^%s+", ""):gsub("%s+$", "")
    local modifier = modifiers[string.upper(value)]

    if modifier then
      modmask = modmask + modifier
    else
      key = value
    end
  end

  return modmask, key
end

local function lua_literal(value)
  local value_type = type(value)

  if value_type == "string" then
    return string.format("%q", value)
  elseif value_type == "number" or value_type == "boolean" then
    return tostring(value)
  elseif value_type == "table" then
    local parts = {}
    local keys = {}
    local array_length = #value

    for index = 1, array_length do
      parts[#parts + 1] = lua_literal(value[index])
    end

    for key in pairs(value) do
      if not (type(key) == "number" and key >= 1 and key <= array_length and math.floor(key) == key) then
        keys[#keys + 1] = key
      end
    end

    table.sort(keys, function(left, right)
      return tostring(left) < tostring(right)
    end)

    for _, key in ipairs(keys) do
      local key_prefix
      if type(key) == "string" and key:match("^[%a_][%w_]*$") then
        key_prefix = key .. " = "
      else
        key_prefix = "[" .. lua_literal(key) .. "] = "
      end

      parts[#parts + 1] = key_prefix .. lua_literal(value[key])
    end

    return "{ " .. table.concat(parts, ", ") .. " }"
  elseif value_type == "nil" then
    return "nil"
  else
    return "nil"
  end
end

local function call_expression(path, ...)
  local args = {}

  for index = 1, select("#", ...) do
    args[index] = lua_literal(select(index, ...))
  end

  return path .. "(" .. table.concat(args, ", ") .. ")"
end

local function dispatcher(kind, arg, expr)
  return {
    __omarchy_dispatcher = true,
    kind = kind or "",
    arg = arg or "",
    expr = expr or "",
  }
end

local function dsp_proxy(path)
  return setmetatable({ path = path }, {
    __index = function(self, key)
      return dsp_proxy(self.path .. "." .. tostring(key))
    end,
    __call = function(self, ...)
      local first_arg = ...
      local expr = call_expression(self.path, ...)

      if self.path == "hl.dsp.exec_cmd" and type(first_arg) == "string" then
        return dispatcher("exec", first_arg, expr)
      end

      return dispatcher("lua", expr, expr)
    end,
  })
end

-- Stand-in for every Hyprland value the config reads while we only want its
-- binds. It has to be safe for the loops and comparisons user configs run at
-- load time: `ipairs` over it yields nothing (below), and comparisons,
-- arithmetic, and concatenation degrade to harmless values instead of raising
-- and aborting the scan halfway through the config.
local noop
noop = setmetatable({}, {
  -- A collection answers its first index and `list[#list]` (which is 0) with a
  -- stand-in and every other number with nil, so `while list[i] do` ends.
  __index = function(_, key)
    if type(key) == "number" and key ~= 1 and key ~= 0 then
      return nil
    end

    return noop
  end,
  __call = function()
    return noop
  end,
  __len = function()
    return 0
  end,
  __lt = function()
    return false
  end,
  __le = function()
    return false
  end,
  __unm = function()
    return 0
  end,
  __add = function()
    return 0
  end,
  __sub = function()
    return 0
  end,
  __mul = function()
    return 0
  end,
  __div = function()
    return 0
  end,
  __mod = function()
    return 0
  end,
  __idiv = function()
    return 0
  end,
  __pow = function()
    return 0
  end,
  __concat = function(left, right)
    if rawequal(left, noop) then
      return tostring(right)
    end

    return tostring(left)
  end,
  __tostring = function()
    return ""
  end,
})

-- A stub collection is empty to `ipairs`, so a loop over it never runs its
-- body against stand-in values.
local raw_ipairs = ipairs
function ipairs(list)
  if rawequal(list, noop) then
    return function() end, list, 0
  end

  return raw_ipairs(list)
end

hl = setmetatable({
  dsp = dsp_proxy("hl.dsp"),
  bind = function(keys, bind_dispatcher, opts)
    opts = opts or {}

    if opts.description and opts.description ~= "" then
      local modmask, key = split_keys(keys)
      local kind = ""
      local arg = ""

      if type(bind_dispatcher) == "table" and bind_dispatcher.__omarchy_dispatcher then
        kind = bind_dispatcher.kind or ""
        arg = bind_dispatcher.arg or bind_dispatcher.expr or ""
      elseif type(bind_dispatcher) == "string" and bind_dispatcher ~= "" then
        kind = "exec"
        arg = bind_dispatcher
      elseif o and o.bind_commands and o.bind_commands[bind_dispatcher] then
        kind = "exec"
        arg = o.bind_commands[bind_dispatcher]
      elseif o and o.bind_expressions and o.bind_expressions[bind_dispatcher] then
        kind = "lua"
        arg = o.bind_expressions[bind_dispatcher]
      end

      print(table.concat({ tostring(modmask), opts.description, key, kind, arg }, "\t"))
    end

    return noop
  end,
  get_config = function()
    return nil
  end,
}, {
  __index = function()
    return noop
  end,
})

local config = os.getenv("HOME") .. "/.config/hypr/hyprland.lua"
local file = io.open(config, "r")

if file then
  file:close()
  -- Stops a runaway loop in the config long before the timeout above, which
  -- stays the backstop for one the hook cannot reach, such as in a coroutine.
  debug.sethook(function()
    error("instruction limit exceeded")
  end, "", 50000000)
  local ok, err = pcall(dofile, config)
  debug.sethook()
  if not ok and os.getenv("DEBUG") == "1" then
    io.stderr:write("[DEBUG] lua bind scan failed: " .. tostring(err) .. "\n")
  end
end
