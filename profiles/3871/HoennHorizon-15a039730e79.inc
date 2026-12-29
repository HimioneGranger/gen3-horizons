    if view.rs and (s.rootId=='RU_BATTLE_TOWER_OUTSIDE' or s.rootId=='SA_BATTLE_TOWER_OUTSIDE') then
     -- The Tower sea sits at 0.1 cells. Project the same ocean contact as Frontier.
     local distance=math.max(1,fg.start+.53*(fg.finish-fg.start))
     local slope=math.min(.024,math.max(0,eye[2]-.1)/distance)
     shader:send('waterContact',slope>0);shader:send('seaSlope',slope)
    elseif not view.rs or self.seaVisible then
