<#include "mcitems.ftl">
<@addTemplate file="utils/entity/entity_set_slot.java.ftl"/>
entitySetSlot(${input$entity}, ${mappedMCItemToItemStackCode(input$slotitem, 1)}, ${opt.toInt(input$slotid)}, ${opt.toInt(input$amount)});