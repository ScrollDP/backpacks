# @s is the menu!
# Repair pages of two page backpacks that got the wrong layout.
tag @s add backpacks.repair_menu
execute as @a[tag=backpacks.mainhand] if score @s backpacks.id = @n[tag=backpacks.repair_menu] backpacks.id if data entity @s SelectedItem.components."minecraft:custom_data".backpacks.contents.pages[1] run tag @n[tag=backpacks.repair_menu] add backpacks.two_pages
execute as @a[tag=backpacks.offhand] if score @s backpacks.id = @n[tag=backpacks.repair_menu] backpacks.id if data entity @s equipment.offhand.components."minecraft:custom_data".backpacks.contents.pages[1] run tag @n[tag=backpacks.repair_menu] add backpacks.two_pages
tag @s remove backpacks.repair_menu

# First page has no locked slots, only the "Next Page" arrow:
execute if entity @s[tag=backpacks.two_pages] if score @s backpacks.pages matches 0 run data remove entity @s Items[{components:{"minecraft:custom_data":{menu_backpack:{empty:1b}}}}]
execute if entity @s[tag=backpacks.two_pages] if score @s backpacks.pages matches 0 unless items entity @s container.26 * run item replace entity @s container.26 with arrow[custom_name={color:'green',italic:false,translate:'menu.backpacks.interaction.next_page'},item_model="backpacks:gui/next_page",custom_data={menu_backpack:{next_page:1b,Slot:26}}]

# Second page needs the "Go Back" arrow:
execute if entity @s[tag=backpacks.two_pages] if score @s backpacks.pages matches 1 if items entity @s container.18 *[custom_data~{menu_backpack:{empty:1b}}] run item replace entity @s container.18 with air
execute if entity @s[tag=backpacks.two_pages] if score @s backpacks.pages matches 1 unless items entity @s container.18 * run item replace entity @s container.18 with arrow[custom_name={translate:'menu.backpacks.interaction.go_back',color:'green',italic:false},custom_data={menu_backpack:{go_back:1b,Slot:18}},item_model="backpacks:gui/go_back"]

tag @s remove backpacks.two_pages
