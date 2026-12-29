 src=src:gsub('applyRangeFog%((applyNativeWorld%b())%)',function(v)return 'seaContact(applyRangeFog(waterLight('..v..')))' end)
