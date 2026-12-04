private static void entitySetSlot(Entity entity, ItemStack stack, int slotId, int amount) {
	entity.getCapability(ForgeCapabilities.ITEM_HANDLER, null).ifPresent(capability -> {
		if (capability instanceof IItemHandlerModifiable _modHandler) {
			ItemStack _setstack = stack.copy();
			_setstack.setCount(amount);
			_modHandler.setStackInSlot(slotId, _setstack);
		}
	});
}