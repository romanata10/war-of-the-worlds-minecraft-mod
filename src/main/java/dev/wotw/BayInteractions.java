package dev.wotw;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerPlayer;

final class BayInteractions {
    static final String[] ACTORS = {"bay_ex", "bay_robin", "bay_rachel", "bay_reporter", "bay_ogilvy", "bay_officer"};

    static String blocks(BlockPos pos) {
        return switch (pos.getX()) {
            case -73 -> pos.getY() == 65 && pos.getZ() == 4 ? "clock_out" : null;
            case -21 -> pos.getY() == 64 && pos.getZ() == 12 ? "order" : null;
            case 80 -> pos.getY() == 64 && pos.getZ() == 20 ? "pantry" : null;
            case 83 -> pos.getY() == 60 && pos.getZ() == 23 ? "sleep_house" : null;
            case 112 -> pos.getY() == 60 && pos.getZ() == 65 ? "sleep_shelter" : null;
            default -> null;
        };
    }

    static boolean signal(ServerPlayer player, String action) {
        var server = player.getServer();
        if (server == null || player.level() != server.overworld() || !player.getTags().contains("bay_protagonist")
                || !server.overworld().getGameRules().getBoolean(Worlds.STORY_2005)) return false;
        server.getCommands().performPrefixedCommand(player.createCommandSourceStack().withPermission(2).withSuppressedOutput(),
                "function wotw:bay/interact/" + action);
        return true;
    }
}
