pfUI:RegisterModule("hdgraphic", "vanilla", function ()
  -- extend options slider ranges for enhanced graphics
  if GameOptions then
    for _, category in ipairs(GameOptions) do
      if category.options then
        for _, option in ipairs(category.options) do
          if option.cvar == "farclip" then
            option.maxval = 1277
            option.step = (1277 - option.minval) / 10
          elseif option.cvar == "smallCull" then
            option.maxval = 15
            option.step = 1
          end
        end
      end
    end
  end

  local function ApplyHDSettings()
    local detail = tonumber(GetCVar("smallCull")) or 0
    if detail > 2 then
      ConsoleExec("frillDensity " .. (detail + 1) * 16)
      ConsoleExec("lodDist " .. 100 + detail * 10)
      ConsoleExec("nearClip " .. detail * 2 / 100)
      ConsoleExec("maxLOD " .. detail)
      ConsoleExec("footstepBias " .. detail / 15)
      ConsoleExec("DistCull " .. 500 + detail * 25.92)

      ConsoleExec("SkyCloudLOD 1")
      ConsoleExec("mapObjLightLOD 2")
      ConsoleExec("texLodBias -1")
    else
      ConsoleExec("frillDensity 24")
      ConsoleExec("lodDist 100")
      ConsoleExec("nearClip 0.1")
      ConsoleExec("maxLOD 0")
      ConsoleExec("footstepBias 0.125")
      ConsoleExec("DistCull 500")

      ConsoleExec("SkyCloudLOD 0")
      ConsoleExec("mapObjLightLOD 0")
      ConsoleExec("texLodBias 0")
    end
  end

  -- apply on load
  ApplyHDSettings()

  -- reapply when environment detail changes via the options panel
  local HookSetCVar = SetCVar
  function _G.SetCVar(cvar, value, name)
    HookSetCVar(cvar, value, name)
    if cvar == "smallCull" then
      ApplyHDSettings()
    end
  end
end)
