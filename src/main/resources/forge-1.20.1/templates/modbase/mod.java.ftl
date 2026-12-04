<#-- @formatter:off -->
package ${package};

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

@Mod("${modid}") public class ${JavaModName} {

	public static final Logger LOGGER = LogManager.getLogger(${JavaModName}.class);

	public static final String MODID = "${modid}";

	public ${JavaModName}(FMLJavaModLoadingContext context) {
		// Start of user code block mod constructor
		// End of user code block mod constructor

		MinecraftForge.EVENT_BUS.register(this);

		IEventBus bus = context.getModEventBus();
		<@javacompress>
		<#if w.hasSounds()>${JavaModName}Sounds.REGISTRY.register(bus);</#if>
		<#if types.base_blocks?has_content>${JavaModName}Blocks.REGISTRY.register(bus);</#if>
		<#if types.base_blockentities?has_content>${JavaModName}BlockEntities.REGISTRY.register(bus);</#if>
		<#if types.base_items?has_content>${JavaModName}Items.REGISTRY.register(bus);</#if>
		<#if types.base_entities?has_content>${JavaModName}Entities.REGISTRY.register(bus);</#if>
		<#if w.hasItemsInTabs()>${JavaModName}Tabs.REGISTRY.register(bus);</#if>
		<#if types.base_features?has_content>${JavaModName}Features.REGISTRY.register(bus);</#if>
		<#if types.features?filter(e -> e.getModElement().getMetadata("has_nbt_structure")??)?size != 0>StructureFeature.REGISTRY.register(bus);</#if>
		<#if types.paintings?has_content>${JavaModName}Paintings.REGISTRY.register(bus);</#if>
		<#if types.potions?has_content>${JavaModName}Potions.REGISTRY.register(bus);</#if>
		<#if types.potioneffects?has_content>${JavaModName}MobEffects.REGISTRY.register(bus);</#if>
		<#if types.enchantments?has_content>${JavaModName}Enchantments.REGISTRY.register(bus);</#if>
		<#if types.guis?has_content>${JavaModName}Menus.REGISTRY.register(bus);</#if>
		<#if types.particles?has_content>${JavaModName}ParticleTypes.REGISTRY.register(bus);</#if>
		<#if types.villagerprofessions?has_content>${JavaModName}VillagerProfessions.PROFESSIONS.register(bus);</#if>
		<#if types.fluids?has_content>
			${JavaModName}Fluids.REGISTRY.register(bus);
			${JavaModName}FluidTypes.REGISTRY.register(bus);
		</#if>
		<#if types.attributes?has_content>${JavaModName}Attributes.REGISTRY.register(bus);</#if>
		<#if types.bannerpatterns?has_content>${JavaModName}BannerPatterns.REGISTRY.register(bus);</#if>
		<#if types.loottables?filter(e -> e.hasLootModifier())?size != 0>${JavaModName}LootModifier.REGISTRY.register(bus);</#if>
		</@javacompress>

		// Start of user code block mod init
		// End of user code block mod init
	}

	// Start of user code block mod methods
	// End of user code block mod methods

	<#-- Networking support below -->
	private static final String PROTOCOL_VERSION = "1";
	public static final SimpleChannel PACKET_HANDLER = NetworkRegistry.newSimpleChannel(
			new ResourceLocation(MODID, MODID),
			() -> PROTOCOL_VERSION,
			PROTOCOL_VERSION::equals,
			<#if settings.isServerSideOnly()>clientVersion -> true<#else>PROTOCOL_VERSION::equals</#if>
	);

	private static int messageID = 0;

	public static <T> void addNetworkMessage(Class<T> messageType, BiConsumer<T, FriendlyByteBuf> encoder, Function<FriendlyByteBuf, T> decoder,
										BiConsumer<T, Supplier<NetworkEvent.Context>> messageConsumer) {
		PACKET_HANDLER.registerMessage(messageID, messageType, encoder, decoder, messageConsumer);
		messageID++;
	}

	<#-- Wait procedure block support below -->
	private static final Queue<IntObjectPair<Runnable>> workToBeScheduled = new ConcurrentLinkedQueue<>();
	private static final PriorityQueue<TickTask> workQueue = new PriorityQueue<>(Comparator.comparingInt(TickTask::getTick));

	public static void queueServerWork(int delay, Runnable action) {
		if (Thread.currentThread().getThreadGroup() == SidedThreadGroups.SERVER)
			workToBeScheduled.add(new IntObjectImmutablePair<>(delay, action));
	}

	@SubscribeEvent public void tick(TickEvent.ServerTickEvent event) {
		if(event.phase == TickEvent.Phase.END) {
            int currentTick = event.getServer().getTickCount();

            IntObjectPair<Runnable> work;
            while ((work = workToBeScheduled.poll()) != null) {
                workQueue.add(new TickTask(currentTick + work.leftInt(), work.right()));
            }

            while (!workQueue.isEmpty() && currentTick >= workQueue.peek().getTick()) {
                workQueue.poll().run();
            }
        }
	}
}
<#-- @formatter:on -->