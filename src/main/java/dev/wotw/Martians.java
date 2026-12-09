package dev.wotw;

import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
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

    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Car>> CAR = TYPES.register("sedan", () ->
            EntityType.Builder.of(Car::new, MobCategory.MISC).sized(1.35f, 1.15f).clientTrackingRange(10).updateInterval(1).build("sedan"));

    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Pilot>> BAY_ALIEN = TYPES.register("bay_alien", () ->
            EntityType.Builder.of(Pilot::new, MobCategory.CREATURE).sized(.85f,1.5f).clientTrackingRange(10).build("bay_alien"));
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> BAY_TRIPOD = bayMachine("bay_tripod",3.6f,15f);
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> UBARPOD = bayMachine("ubarpod",5.0f,20f);
    public static final net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> BAY_PROBE = bayMachine("bay_probe",.8f,.65f);

    private static net.neoforged.neoforge.registries.DeferredHolder<EntityType<?>,EntityType<Machine>> bayMachine(String name, float width, float height) {
        return TYPES.register(name, () -> EntityType.Builder.of(Machine::new,MobCategory.MISC).sized(width,height)
                .clientTrackingRange(16).updateInterval(1).fireImmune().build(name));
    }

    private Martians() {}

    static void register(IEventBus bus) {
        TYPES.register(bus);
        bus.addListener(Martians::attributes);
    }

    private static void attributes(EntityAttributeCreationEvent event) {
        event.put(PILOT.get(), PathfinderMob.createMobAttributes().add(Attributes.MAX_HEALTH, 18)
                .add(Attributes.MOVEMENT_SPEED, .28).build());
        event.put(BAY_ALIEN.get(), PathfinderMob.createMobAttributes().add(Attributes.MAX_HEALTH, 18).add(Attributes.MOVEMENT_SPEED, .24).build());
        for (var type : java.util.List.of(SAUCER, TRIPOD, BAY_TRIPOD, UBARPOD, BAY_PROBE, CAR)) {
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

    public static final class Car extends PathfinderMob {
        public Car(EntityType<? extends Car> type, Level level) { super(type, level); }

        @Override protected InteractionResult mobInteract(Player player, InteractionHand hand) {
            if (isVehicle()) return InteractionResult.PASS;
            if (!level().isClientSide) player.startRiding(this);
            return InteractionResult.sidedSuccess(level().isClientSide);
        }

        @Override public void tick() {
            super.tick();
            if (level().isClientSide || !(getTags().contains("wotw_ride") || getTags().contains("bay_van") || getTags().contains("bay_commute"))) return;
            // The journey is on rails narratively, not physically: the sedan follows the road.
            double x = getX(), z = getZ();
            if (getTags().contains("bay_van") || getTags().contains("bay_commute")) {
                boolean van = getTags().contains("bay_van");
                double destination = van ? 74 : -24;
                double dz = (van ? 15.5 : 3.5) - z;
                if (isVehicle() && x < destination) {
                    var v = new Vec3(Math.min(.95, (destination-x)*.30), getDeltaMovement().y, dz*.14);
                    setDeltaMovement(getDeltaMovement().lerp(v,.3));
                    faceMotion(this,v);
                }
                return;
            }
            Vec3 target = x < -17 ? new Vec3(-16, 64, 2.0) : x < 61 ? new Vec3(62, 64, 1.5) : new Vec3(81, 64, 5.5);
            Vec3 direction = new Vec3(target.x-x, 0, target.z-z);
            if (!isVehicle() || direction.lengthSqr() < .8) {
                setDeltaMovement(getDeltaMovement().multiply(.4, 1, .4));
                return;
            }
            var v = direction.normalize().scale(.91);
            setDeltaMovement(getDeltaMovement().lerp(new Vec3(v.x, getDeltaMovement().y, v.z), .24));
            faceMotion(this,v);
        }
    }

    private static void faceMotion(PathfinderMob e, Vec3 motion) {
        if (motion.horizontalDistanceSqr() > .002) {
            float yaw = (float)Math.toDegrees(Math.atan2(-motion.x, motion.z));
            e.setYRot(yaw);
            e.setYHeadRot(yaw);
            e.setYBodyRot(yaw);
        }
    }

    public static final class Machine extends PathfinderMob {
        private Vec3 course;
        private double cruise = .35;
        public Machine(EntityType<? extends Machine> type, Level level) { super(type, level); }

        @Override public void addAdditionalSaveData(CompoundTag tag) {
            super.addAdditionalSaveData(tag);
            if (course != null) {
                tag.putDouble("CourseX", course.x);
                tag.putDouble("CourseY", course.y);
                tag.putDouble("CourseZ", course.z);
                tag.putDouble("Cruise", cruise);
            }
        }

        @Override public void readAdditionalSaveData(CompoundTag tag) {
            super.readAdditionalSaveData(tag);
            course = tag.contains("CourseX") ? new Vec3(tag.getDouble("CourseX"), tag.getDouble("CourseY"), tag.getDouble("CourseZ")) : null;
            cruise = tag.contains("Cruise") ? Math.clamp(tag.getDouble("Cruise"), .08, .9) : .35;
        }

        @Override public void tick() {
            setNoGravity(true);
            super.tick();
            if (level().isClientSide) return;
            Vec3 target = course;
            if (getTags().contains("wotw_scout")) {
                var player = level().getNearestPlayer(this, 72);
                if (player != null) {
                    double phase = tickCount * .026;
                    target = player.position().add(Math.sin(phase) * 10, 8 + Math.sin(phase*2) * 2, Math.cos(phase)*10);
                }
            }
            if (target != null) {
                Vec3 step = target.subtract(position()).scale(.12);
                if (step.lengthSqr() > cruise*cruise) step = step.normalize().scale(cruise);
                setDeltaMovement(getDeltaMovement().lerp(step, .30));
                faceMotion(this,step);
            }
        }
    }
}
