  -- These narrow channels lose the neighboring water sector at the bank.
  -- Close the fan below native water, without modifying the hysteresis cache.
  if on and view.bankContact and V.mod.options:get('contextual_horizons')~=false then
    for i=1,seg do on[i]=true end
  end
