barbaric_weapon = kts.ItemType { -- similar to sword but with graphic of an axe
    type = "held",
    graphic = base.g_axe,
    overlay = kts.Overlay { base.g_axe_north, base.g_axe_east, base.g_axe_south, base.g_axe_west },

    melee_backswing_time = base.ts*2,
    melee_downswing_time = base.ts*2,
    melee_damage = base.rng_range(1, 1),
    melee_stun_time = base.rng_time_range(1, 2),
    melee_tile_damage = 1,
    parry_chance = 0.66
}

local function snd_barb()
	kts.PlaySound(cxt.pos, Assets.s_barb_ugh, 9000)
end

local function snd_shaman()
	kts.PlaySound(cxt.pos, Assets.s_shaman_ugh, 9000)
end

m_barbarian = kts.MonsterType {
   type = "walking",
   health = base.rng_range(5, 6),
   speed = 80,
   anim = Assets.a_barbarian,
   corpse_tiles = Assets.t_barb_corpses,
   on_attack = snd_barb,
   on_damage = snd_barb,
   on_death = Funcs.barb_death,
   on_move = function()
      if kts.RandomChance(0.05) then
         snd_barb()
      end
   end,

   weapon = barbaric_weapon,
   ai_avoid = base.all_open_pit_tiles,
   ai_fear = {base.i_wand_of_undeath, base.i_wand_of_destruction, base.i_necronomicon}
}

shaman_weapon = kts.ItemType {
    type = "held",
    graphic = base.g_wand,
    overlay = kts.Overlay { base.g_wand_north, base.g_wand_east, base.g_wand_south, base.g_wand_west },

    melee_backswing_time = base.ts,
    melee_downswing_time = base.ts,
    melee_damage = base.rng_range(0, 1),
    melee_stun_time = base.rng_time_range(0, 1),
    melee_tile_damage = 0,
    parry_chance = 0.66
}

m_shaman = kts.MonsterType {
   type = "walking",
   health = base.rng_range(10, 12),
   speed = 60,
   anim = Assets.a_shaman,
   corpse_tiles = Assets.t_shaman_corpses,
   on_attack = snd_shaman,
   on_damage = snd_shaman,
   on_death = Funcs.shaman_death,
   on_move = Funcs.shaman_move,

   weapon = shaman_weapon,
   ai_avoid = base.all_open_pit_tiles,
   ai_hit = {base.i_bear_trap_open},
   ai_fear = {base.i_wand_of_undeath, base.i_wand_of_destruction},
}
