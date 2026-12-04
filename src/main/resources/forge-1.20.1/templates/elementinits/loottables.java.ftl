<#--
 # MCreator (https://mcreator.net/)
 # Copyright (C) 2012-2020, Pylo
 # Copyright (C) 2020-2023, Pylo, opensource contributors
 #
 # This program is free software: you can redistribute it and/or modify
 # it under the terms of the GNU General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 #
 # This program is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 # GNU General Public License for more details.
 #
 # You should have received a copy of the GNU General Public License
 # along with this program.  If not, see <https://www.gnu.org/licenses/>.
 #
 # Additional permission for code generator templates (*.ftl files)
 #
 # As a special exception, you may create a larger work that contains part or
 # all of the MCreator code generator templates (*.ftl files) and distribute
 # that work under terms of your choice, so long as that work isn't itself a
 # template for code generation. Alternatively, if you modify or redistribute
 # the template itself, you may (at your option) remove this special exception,
 # which will cause the template and the resulting code generator output files
 # to be licensed under the GNU General Public License without this special
 # exception.
-->

<#-- @formatter:off -->

<#include "../procedures.java.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

import java.util.function.Supplier;

@Mod.EventBusSubscriber(bus = Mod.EventBusSubscriber.Bus.MOD) public class ${JavaModName}LootModifier {
    public static final DeferredRegister<Codec<? extends IGlobalLootModifier>> REGISTRY = DeferredRegister.create(ForgeRegistries.Keys.GLOBAL_LOOT_MODIFIER_SERIALIZERS, ${JavaModName}.MODID);
    public static final RegistryObject<Codec<${JavaModName}LootTableModifier>> LOOT_MODIFIER = REGISTRY.register("add_table", ${JavaModName}LootTableModifier.CODEC);

    private static class ${JavaModName}LootTableModifier extends LootModifier {
        private static final Codec<${JavaModName}LootTableModifier> CODEC = RecordCodecBuilder.create(
            builder -> codecStart(instance)
            .and(ResourceLocation.CODEC.fieldOf("table").forGetter(m -> m.table))
            .apply(instance, ${JavaModName}LootTableModifier::new));

        private final ResourceLocation table;

        ${JavaModName}LootTableModifier(LootItemCondition[] conditions, ResourceLocation table) {
            super(conditions);
            this.table = table;
        }

        @Override protected ObjectArrayList<ItemStack> doApply(ObjectArrayList<ItemStack> generatedLoot, LootContext context) {
            context.getResolver().getLootTable(table).getRandomItemsRaw(context, generatedLoot::add);
            return generatedLoot;
        }

        @Override public Codec<? extends IGlobalLootModifier> codec() {
            return CODEC;
        }
    }
}
<#-- @formatter:on -->