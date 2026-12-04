<#include "mcitems.ftl">
{
	final int _slotid = ${opt.toInt(input$slotid)};
	final int _amount = ${opt.toInt(input$amount)};
	final ItemStack _setstack = ${mappedMCItemToItemStackCode(input$slotitem, 1)}.copy();
	${input$entity}.getCapability(ForgeCapabilities.ITEM_HANDLER, null).ifPresent(capability -> {
		if (capability instanceof IItemHandlerModifiable _modHandlerEntSetSlot) {
			_setstack.setCount(_amount);
			_modHandlerEntSetSlot.setStackInSlot(_slotid, _setstack);
		}
	});
}