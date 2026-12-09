package dev.wotw;

import net.minecraft.world.level.GameRules;
import net.neoforged.fml.ModContainer;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.config.ModConfig;
import net.neoforged.neoforge.common.ModConfigSpec;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.event.tick.ServerTickEvent;

@Mod(Worlds.ID)
public final class Worlds {
    public static final String ID = "wotw";
    public static final GameRules.Key<GameRules.BooleanValue> STORY = GameRules.register(
            "wotw:story1953", GameRules.Category.MISC, GameRules.BooleanValue.create(false));
    public static final GameRules.Key<GameRules.BooleanValue> STORY_2005 = GameRules.register(
            "wotw:story2005", GameRules.Category.MISC, GameRules.BooleanValue.create(false));
    private static final ModConfigSpec SPEC;
    private static final ModConfigSpec.BooleanValue ENCOUNTERS;
    static {
        var builder = new ModConfigSpec.Builder();
        ENCOUNTERS = builder.comment("Let Martian scouts appear in ordinary survival worlds.")
                .define("sandboxScouts", true);
        SPEC = builder.build();
    }

    public Worlds(ModContainer container, IEventBus bus) {
        Martians.register(bus);
        container.registerConfig(ModConfig.Type.COMMON, SPEC);
        NeoForge.EVENT_BUS.addListener(this::tick);
        var interactions = new StoryInteractions();
        NeoForge.EVENT_BUS.addListener(interactions::interactActor);
        NeoForge.EVENT_BUS.addListener(interactions::interactBlock);
    }

    private void tick(ServerTickEvent.Post event) {
        var server = event.getServer();
        if (server.getPlayerList().getPlayerCount() == 0) return;
        var source = server.createCommandSourceStack().withSuppressedOutput();
        if (server.overworld().getGameRules().getBoolean(STORY_2005)) {
            if (server.getTickCount() % 2 == 0)
                server.getCommands().performPrefixedCommand(source, "function wotw:bay/tick");
        } else if (server.overworld().getGameRules().getBoolean(STORY)) {
            if (server.getTickCount() % 2 == 0)
                server.getCommands().performPrefixedCommand(source, "function wotw:story/tick");
        } else if (ENCOUNTERS.get() && server.getTickCount() % 2400 == 0) {
            server.getCommands().performPrefixedCommand(source, "function wotw:sandbox/tick");
        }
    }
}
