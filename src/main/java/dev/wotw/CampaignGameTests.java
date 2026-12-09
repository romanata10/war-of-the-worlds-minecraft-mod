package dev.wotw;

import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.Registries;
import net.minecraft.gametest.framework.GameTest;
import net.minecraft.gametest.framework.GameTestHelper;
import net.minecraft.resources.ResourceKey;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.level.block.Blocks;
import net.neoforged.neoforge.gametest.GameTestHolder;
import net.neoforged.neoforge.gametest.PrefixGameTestTemplate;

@GameTestHolder(Worlds.ID)
@PrefixGameTestTemplate(false)
public final class CampaignGameTests {
    @GameTest(template = "smoke", timeoutTicks = 400)
    public static void loadsCampaignAndBuildsSuburb(GameTestHelper helper) {
        var server = helper.getLevel().getServer();
        var id = ResourceLocation.fromNamespaceAndPath(Worlds.ID, "suburb");
        var suburb = server.getLevel(ResourceKey.create(Registries.DIMENSION, id));
        helper.assertTrue(suburb != null, "Suburb dimension missing");
        for (int i = 0; i <= 28; i++) {
            var stage = ResourceLocation.fromNamespaceAndPath(Worlds.ID, String.format(java.util.Locale.ROOT, "story/stage/%02d", i));
            helper.assertTrue(server.getFunctions().get(stage).isPresent(), "Unloaded story function: " + stage);
        }
        for (String function : new String[]{"story/start", "story/tick", "story/update", "story/build", "story/pilot",
                "story/interact/postman", "story/interact/home_bed", "story/interact/scientist", "story/interact/tent_bed"}) {
            var name = ResourceLocation.fromNamespaceAndPath(Worlds.ID, function);
            helper.assertTrue(server.getFunctions().get(name).isPresent(), "Unloaded campaign function: " + name);
        }
        var source = server.createCommandSourceStack().withLevel(suburb).withSuppressedOutput();
        server.getCommands().performPrefixedCommand(source, "function wotw:story/prepare");
        helper.succeedWhen(() -> {
            for (int x = -64; x <= 143; x += 16) {
                for (int z = -64; z <= 79; z += 16) {
                    helper.assertTrue(suburb.hasChunkAt(new BlockPos(x, 64, z)), "Waiting for map chunks");
                }
            }
            helper.assertTrue(suburb.getBlockState(new BlockPos(-10, 63, 14)).is(Blocks.GRASS_BLOCK), "Unexpected foundation height");
            server.getCommands().performPrefixedCommand(source, "function wotw:story/build");
            helper.assertTrue(suburb.getBlockState(new BlockPos(-14, 64, 14)).is(Blocks.WHITE_BED), "Bedroom failed to generate");
            helper.assertTrue(suburb.getBlockState(new BlockPos(-10, 64, 14)).isAir(), "Player spawn is obstructed");
            helper.assertTrue(suburb.getBlockState(new BlockPos(12, 60, 33)).is(Blocks.BARREL), "Cellar supplies missing");
            helper.assertTrue(suburb.getBlockState(new BlockPos(83, 64, 5)).is(Blocks.POWERED_RAIL), "Crater access missing");
        });
    }
}
