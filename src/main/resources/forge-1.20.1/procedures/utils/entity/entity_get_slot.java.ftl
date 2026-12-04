private static ItemStack entityGetSlot(Entity entity, int slotId) {
    AtomicReference<ItemStack> result = new AtomicReference<>(ItemStack.EMPTY);
	entity.getCapability(ForgeCapabilities.ITEM_HANDLER, null).ifPresent(capability -> {
		if (capability instanceof IItemHandlerModifiable _modHandler)
			result.set(_modHandler.getStackInSlot(slotId).copy());
	});

	return result.get();
}