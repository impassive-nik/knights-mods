Data = {
  mission_selected = false,
  heroes = {},
  barb_gems = {},
}

function Data.get_hero(player)
  local pid = kts.GetPlayerID(player)
  local hero = Data.heroes[pid]
  if hero == nil then
    hero = {player=player, num_barb_gems=0, has_revive_gem=false, respawns=-1}
    Data.heroes[pid] = hero
  end
  return hero
end

function Data.add_barb_gem_at(pos)
  for i=1,#Data.barb_gems do
    local gems = Data.barb_gems[i]
    if gems.pos.x == pos.x and gems.pos.y == pos.y then
      gems.num = gems.num + 1
      return
    end
  end
  table.insert(Data.barb_gems, {pos=pos, num=1})
end

function Data.get_barb_gems_at(pos)
  for i=1,#Data.barb_gems do
    local gems = Data.barb_gems[i]
    if gems.pos.x == pos.x and gems.pos.y == pos.y then
      return gems.num
    end
  end
  return 0
end

function Data.retrieve_barb_gem_from(pos)
  for i=1,#Data.barb_gems do
    local gems = Data.barb_gems[i]
    if gems.pos.x == pos.x and gems.pos.y == pos.y then
      local num = gems.num
      gems.num = 0
      return num
    end
  end
  return 1
end
