Menu = {
}

-- These functions came directly from the old "menu" module

function Menu.get_menu_item(id)
   for k,v in ipairs(kts.MENU.items) do
      if v.id == id then
         return v
      end
   end
   error("Menu item '" .. id .. "' does not exist!")
end

function Menu.get_menu_choice(item_id, choice_id)
   local item = Menu.get_menu_item(item_id)
   for k,v in ipairs(item.choices) do
      if v.id == choice_id then
         return v
      end
   end
   error("Menu item '" .. item_id .. "' does not have any choice named '" .. choice_id .. "'!")
end

function Menu.add_menu_item(item)
   table.insert(kts.MENU.items, item) -- Add it at the end.
end

function Menu.add_menu_choice(item_id, new_choice)
   local item = Menu.get_menu_item(item_id)
   table.insert(item.choices, new_choice)  -- Add it at the end.
end

local mission_descriptors = {}

function Menu.override_mission_description(mission_id, description_func)
   if type(description_func) == "function" then
      mission_descriptors[mission_id] = description_func
   else
      mission_descriptors[mission_id] = function(S) return description_func end
   end
end

local original_describe_quest = kts.MENU.describe_quest_func
kts.MENU.describe_quest_func = function (S)
   local custom_describe_func = mission_descriptors[S.mission]
   if custom_describe_func ~= nil then
      local result = custom_describe_func(select)
      if result ~= nil then
         return result
      end
   end
   return original_describe_quest(S)
end