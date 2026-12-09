package dev.wotw;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.neoforged.neoforge.event.entity.player.PlayerInteractEvent;

/** Turns a deliberate player action into a stage signal, never a proximity check. */
final class StoryInteractions {
    private static final String[] ACTORS = {"postman", "crater_doc", "club_guest", "soldier", "scientist", "field_doc"};

    void interactActor(PlayerInteractEvent.EntityInteractSpecific event) {
        if (event.getHand() != InteractionHand.MAIN_HAND || !(event.getEntity() instanceof ServerPlayer player)) return;
        if (player.level().getGameRules().getBoolean(Worlds.STORY_2005)) {
            for (String role : BayInteractions.ACTORS) {
                if (event.getTarget().getTags().contains(role) && BayInteractions.signal(player, role)) {
                    event.setCancellationResult(InteractionResult.SUCCESS);
                    event.setCanceled(true);
                    return;
                }
            }
        }
        for (String actor : ACTORS) {
            if (event.getTarget().getTags().contains(actor) && signal(player, actor)) {
                event.setCancellationResult(InteractionResult.SUCCESS);
                event.setCanceled(true);
                return;
            }
        }
    }

    void interactBlock(PlayerInteractEvent.RightClickBlock event) {
        if (event.getHand() != InteractionHand.MAIN_HAND || !(event.getEntity() instanceof ServerPlayer player)) return;
        BlockPos pos = event.getPos();
        String modern = BayInteractions.blocks(pos);
        if (modern != null && BayInteractions.signal(player, modern)) {
            event.setCancellationResult(InteractionResult.SUCCESS);
            event.setCanceled(true);
            return;
        }
        String action = null;
        if (pos.getX() == -14 && pos.getY() == 64 && (pos.getZ() == 14 || pos.getZ() == 15)) action = "home_bed";
        if (pos.getY() == 64 && pos.getZ() == -24 && (pos.getX() == 49 || pos.getX() == 50)) action = "tent_bed";
        if (pos.equals(new BlockPos(12, 60, 33))) action = "food";
        if (action != null && signal(player, action) && !action.equals("food")) {
            event.setCancellationResult(InteractionResult.SUCCESS);
            event.setCanceled(true);
        }
    }

    private boolean signal(ServerPlayer player, String action) {
        var server = player.getServer();
        if (server == null || !server.overworld().getGameRules().getBoolean(Worlds.STORY)
                || !player.getTags().contains("wotw_protagonist")
                || player.level() != server.overworld()) return false;
        server.getCommands().performPrefixedCommand(player.createCommandSourceStack().withPermission(2).withSuppressedOutput(),
                "function wotw:story/interact/" + action);
        return true;
    }
}
