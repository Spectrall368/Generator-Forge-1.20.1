{
  "type": "${modid}:add_table",
  "conditions": [
    {
      "condition": "forge:loot_table_id",
      "loot_table_id": "${data.lootTableToModify}"
    }
  ],
  "table": "${data.getResourceLocation()}"
}