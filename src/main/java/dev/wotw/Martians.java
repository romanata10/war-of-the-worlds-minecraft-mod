package dev.wotw;

import net.minecraft.core.registries.Registries;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.MobCategory;
import net.minecraft.world.entity.PathfinderMob;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.goal.AvoidEntityGoal;
import net.minecraft.world.entity.ai.goal.LookAtPlayerGoal;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.Vec3;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.neoforge.event.entity.EntityAttributeCreationEvent;
import net.neoforged.neoforge.registries.DeferredRegister;

public final class Martians {
    private static final DeferredRegister<EntityType<?>> TYPES = DeferredRegister.create(Registries.ENTITY_TYPE, Worlds.ID);
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Pilot>> PILOT = TYPES.register("martian_pilot", () ->
            EntityType.Builder.of(Pilot::new, MobCategory.CREATURE).sized(.7f, 1.55f).clientTrackingRange(10).build("martian_pilot"));
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> SAUCER = TYPES.register("war_machine", () ->
            EntityType.Builder.of(Machine::new, MobCategory.MISC).sized(5.7f, 3.1f).clientTrackingRange(16).updateInterval(1).fireImmune().build("war_machine"));
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> TRIPOD = TYPES.register("old_tripod", () ->
            EntityType.Builder.of(Machine::new, MobCategory.MISC).sized(4f, 12f).clientTrackingRange(16).updateInterval(1).fireImmune().build("old_tripod"));

    private Martians() {}

    static void register(IEventBus bus) {
        TYPES.register(bus);
        bus.addListener(Martians::attributes);
    }

    private static void attributes(EntityAttributeCreationEvent event) {
        event.put(PILOT.get(), PathfinderMob.createMobAttributes().add(Attributes.MAX_HEALTH, 18)
                .add(Attributes.MOVEMENT_SPEED, .28).build());
        for (var type : java.util.List.of(SAUCER, TRIPOD)) {
            event.put(type.get(), PathfinderMob.createMobAttributes().add(Attributes.MAX_HEALTH, 80)
                    .add(Attributes.KNOCKBACK_RESISTANCE, 1).build());
        }
    }

    public static final class Pilot extends PathfinderMob {
        public Pilot(EntityType<? extends Pilot> type, Level level) { super(type, level); }

        @Override protected void registerGoals() {
            goalSelector.addGoal(0, new AvoidEntityGoal<>(this, Player.class, 8, 1.15, 1.45,
                    entity -> entity instanceof Player player && player.getMainHandItem().is(Items.IRON_AXE)));
            goalSelector.addGoal(2, new LookAtPlayerGoal(this, Player.class, 12));
        }

        @Override public void aiStep() {
            super.aiStep();
            if (!level().isClientSide && tickCount % 8 == 0) {
                Player player = level().getNearestPlayer(this, 10);
                if (player != null && distanceToSqr(player) > 2.4 && !player.getMainHandItem().is(Items.IRON_AXE)) {
                    getNavigation().moveTo(player, .63);
                }
            }
        }
    }

    public static final class Machine extends PathfinderMob {
        public Machine(EntityType<? extends Machine> type, Level level) { super(type, level); }

        @Override public void tick() {
            setNoGravity(true);
            super.tick();
            if (level().isClientSide || !getTags().contains("wotw_scout")) return;
            var player = level().getNearestPlayer(this, 72);
            if (player == null) { setDeltaMovement(getDeltaMovement().scale(.8)); return; }
            double a = tickCount * .026;
            var target = player.position().add(Math.sin(a) * 10, 8 + Math.sin(a * 2) * 2, Math.cos(a) * 10);
            Vec3 step = target.subtract(position()).scale(.036);
            if (step.lengthSqr() > .32) step = step.normalize().scale(.56);
            setDeltaMovement(getDeltaMovement().lerp(step, .15));
            if (step.horizontalDistanceSqr() > .002) {
                float yaw = (float)Math.toDegrees(Math.atan2(-step.x, step.z));
                setYRot(yaw);
                setYHeadRot(yaw);
            }
        }
    }
}
