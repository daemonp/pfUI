pfUI:RegisterSkin("Barbershop", "vanilla", function ()
  if not BarbershopFrame then return end

  local rawborder, border = GetBorderSize()
  local bpad = rawborder > 1 and border - GetPerfectPixel() or GetPerfectPixel()

  -- Main frame
  StripTextures(BarbershopFrame)
  CreateBackdrop(BarbershopFrame, nil, nil, .75)
  CreateBackdropShadow(BarbershopFrame)

  BarbershopFrame.backdrop:SetPoint("TOPLEFT", 0, 0)
  BarbershopFrame.backdrop:SetPoint("BOTTOMRIGHT", 0, 0)
  EnableMovable(BarbershopFrame)

  -- Banner frame (title decoration)
  StripTextures(BarbershopBannerFrame)

  -- Selectors (hair style, color, facial hair)
  for i = 1, 3 do
    local selector = _G["BarbershopFrameSelector" .. i]
    if selector then
      StripTextures(selector)
      CreateBackdrop(selector, nil, true)

      local prev = _G["BarbershopFrameSelector" .. i .. "Prev"]
      local next = _G["BarbershopFrameSelector" .. i .. "Next"]
      if prev then
        StripTextures(prev)
        SkinArrowButton(prev, "left", 18)
      end
      if next then
        StripTextures(next)
        SkinArrowButton(next, "right", 18)
      end
    end
  end

  -- Money frame border
  if BarbershopFrameMoneyFrame then
    StripTextures(BarbershopFrameMoneyFrame)
  end

  -- Buttons
  SkinButton(BarbershopFrameOkayButton)
  SkinButton(BarbershopFrameCancelButton)
  SkinButton(BarbershopFrameResetButton)
end)
