package dev.wotw;

import net.minecraft.core.BlockPos;
import net.minecraft.gametest.framework.GameTest;
import net.minecraft.gametest.framework.GameTestHelper;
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
        var suburb = server.overworld();
        for (int i = 0; i <= 28; i++) {
            var stage = ResourceLocation.fromNamespaceAndPath(Worlds.ID, String.format(java.util.Locale.ROOT, "story/stage/%02d", i));
            helper.assertTrue(server.getFunctions().get(stage).isPresent(), "Unloaded story function: " + stage);
        }
        for (String function : new String[]{"story/start", "story/tick", "story/update", "story/build", "story/pilot",
                "story/interact/postman", "story/interact/home_bed", "story/interact/scientist", "story/interact/tent_bed"}) {
            var name = ResourceLocation.fromNamespaceAndPath(Worlds.ID, function);
            helper.assertTrue(server.getFunctions().get(name).isPresent(), "Unloaded campaign function: " + name);
        }
        for (int i = 0; i < 40; i++) {
            var stage = ResourceLocation.fromNamespaceAndPath(Worlds.ID, String.format(java.util.Locale.ROOT, "bay/stage/%02d", i));
            helper.assertTrue(server.getFunctions().get(stage).isPresent(), "Unloaded 2005 function: " + stage);
        }
        for (String path : new String[]{"bay/tick", "bay/build", "bay/update", "bay/lightning", "bay/interact/bay_ex"}) {
            var name = ResourceLocation.fromNamespaceAndPath(Worlds.ID, path);
            helper.assertTrue(server.getFunctions().get(name).isPresent(), "Unloaded 2005 function: " + name);
        }
        var source = server.createCommandSourceStack().withLevel(suburb).withSuppressedOutput();
        server.getCommands().performPrefixedCommand(source, "function wotw:story/prepare");
        boolean[] built = {false};
        helper.succeedWhen(() -> {
            for (int x = -64; x <= 143; x += 16) {
                for (int z = -64; z <= 79; z += 16) {
                    helper.assertTrue(suburb.hasChunkAt(new BlockPos(x, 64, z)), "Waiting for map chunks");
                }
            }
            if (!built[0]) {
                server.getCommands().performPrefixedCommand(source, "function wotw:story/build");
                server.getCommands().performPrefixedCommand(source, "function wotw:story/pilot");
                server.getCommands().performPrefixedCommand(source, "function wotw:story/stage/04");
                server.getCommands().performPrefixedCommand(source, "function wotw:story/stage/11");
                built[0] = true;
            }
            helper.assertTrue(suburb.getBlockState(new BlockPos(-63, 63, -63)).is(Blocks.GRASS_BLOCK), "Foundation failed");
            helper.assertTrue(suburb.getBlockState(new BlockPos(-14, 64, 14)).is(Blocks.WHITE_BED), "Bedroom failed to generate");
            helper.assertTrue(suburb.getBlockState(new BlockPos(-10, 64, 14)).isAir(), "Player spawn is obstructed");
            helper.assertTrue(suburb.getBlockState(new BlockPos(12, 60, 33)).is(Blocks.BARREL), "Cellar supplies missing");
            helper.assertTrue(suburb.getBlockState(new BlockPos(83, 63, 5)).is(Blocks.GRAVEL), "Crater access missing");
            var garage = new net.minecraft.world.phys.AABB(-25, 63, 4, -20, 67, 8);
            helper.assertTrue(suburb.getEntitiesOfClass(Martians.Car.class, garage).size() == 1, "Drivable sedan missing");
            var cellar = new net.minecraft.world.phys.AABB(12, 59, 31, 18, 63, 36);
            helper.assertTrue(suburb.getEntitiesOfClass(Martians.Pilot.class, cellar).size() == 1, "Martian pilot is not a real spawned entity");
            var skies = new net.minecraft.world.phys.AABB(60, 68, -32, 84, 82, -12);
            helper.assertTrue(suburb.getEntitiesOfClass(Martians.Machine.class, skies).size() == 2, "War machines failed to spawn");
        });
    }
    @GameTest(template = "smoke", batch = "2005_bay", timeoutTicks = 650)
    public static void buildsIndependentBayMap(GameTestHelper helper) {
        var suburb = helper.getLevel();
        var server = suburb.getServer();
        var source = server.createCommandSourceStack().withLevel(suburb).withSuppressedOutput();
        // The two World Creation modes use different saves. Clear the older test's props
        // here because the GameTest runner reuses the same sacrificial server world.
        server.getCommands().performPrefixedCommand(source, "kill @e[tag=wotw_scene]");
        server.getCommands().performPrefixedCommand(source, "function wotw:bay/prepare");
        int[] phase = {0};
        helper.succeedWhen(() -> {
            for (int x = -96; x <= 159; x += 16) {
                for (int z = -80; z <= 143; z += 16) {
                    helper.assertTrue(suburb.hasChunkAt(new BlockPos(x, 64, z)), "Waiting for Bay map chunks");
                }
            }
            if (phase[0] == 0) {
                server.getCommands().performPrefixedCommand(source, "function wotw:bay/build");
                phase[0] = 1;
            }
            if (phase[0] == 1) {
                if (!suburb.getBlockState(new BlockPos(-73,65,4)).is(Blocks.STONE_BUTTON)) {
                    server.getCommands().performPrefixedCommand(source, "function wotw:bay/build_step");
                }
                // Once the final part ran, the harbor and the final family district both exist.
                int complete = server.getScoreboard()
                        .getOrCreatePlayerScore(net.minecraft.world.scores.ScoreHolder.forName("#boot"), server.getScoreboard().getObjective("wotw05")).get();
                if (complete != 2) {
                    server.getCommands().performPrefixedCommand(source, "function wotw:bay/build_step");
                    helper.assertTrue(false, "Waiting for Bay terrain preparation");
                }
                server.getCommands().performPrefixedCommand(source, "function wotw:bay/stage/01");
                server.getCommands().performPrefixedCommand(source, "function wotw:bay/stage/28");
                phase[0] = 2;
            }
            helper.assertTrue(suburb.getBlockState(new BlockPos(-73,65,4)).is(Blocks.STONE_BUTTON), "Port clock missing");
            helper.assertTrue(suburb.getBlockState(new BlockPos(83,60,23)).is(Blocks.WHITE_BED), "Bay cellar bed missing");
            helper.assertTrue(suburb.getBlockState(new BlockPos(89,62,51)).is(Blocks.WATER), "Ferry river missing");
            var sedan = new net.minecraft.world.phys.AABB(-57,63,1,-53,67,6);
            helper.assertTrue(suburb.getEntitiesOfClass(Martians.Car.class, sedan).size() == 1, "Bay sedan missing");
        });
    }

}
