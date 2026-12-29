-- Directly exercise the live draw, including the weather host path.
local host={compositeHorizonV1=function(_,horizon,...)return horizon:draw(...) end}
for _,k in ipairs({'EM_','RU_','SA_'})do
 local city=k..'SOOTOPOLIS_CITY'
 local scene={rootId=city,rootKey=city,queue={get=function()return {query={base=0}}end}}
 local v={scene=scene,rs=k~='EM_',fogFrame={enabled=true,start=29,finish=58,far=64},worldLighting={}}
 for _,eye in ipairs({{30.5,-.05,53},{9.5,9.95,12},{20.5,7.95,9}})do
  local coast=probe(k..'ROUTE126',73.5,37.5)
  seen={}
  assert(h:composite(host,v,{},eye,1.6)==0 and h.info=='excluded' and next(seen)==nil,city)
  local again=probe(k..'ROUTE126',73.5,37.5)
  for name,xyz in pairs(coast)do for i=1,3 do assert(again[name][i]==xyz[i])end end
  assert(next(again)~=nil)
 end
end
local m
for i=1,20 do local name,t=debug.getupvalue(H.draw,i);if name=='maps'then m=t;break end end
local active,skipped=0,0
for id,rec in pairs(assert(m))do
 if rec[7]=='SootopolisCity' then skipped=skipped+1
 else
  local layers=probe(id,rec[4]/2,rec[5]/2)
  assert(next(layers),id)
  active=active+1
 end
end
assert(active==202 and skipped==3)
