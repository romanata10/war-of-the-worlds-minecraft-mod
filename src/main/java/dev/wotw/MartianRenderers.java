package dev.wotw;

import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.LightTexture;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.entity.EntityRenderer;
import net.minecraft.client.renderer.entity.EntityRendererProvider;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.neoforged.neoforge.client.event.EntityRenderersEvent;

final class MartianRenderers {
    static void register(EntityRenderersEvent.RegisterRenderers event) {
        event.registerEntityRenderer(Martians.PILOT.get(), PilotRenderer::new);
        event.registerEntityRenderer(Martians.SAUCER.get(), context -> new MachineRenderer(context, false));
        event.registerEntityRenderer(Martians.TRIPOD.get(), context -> new MachineRenderer(context, true));
    }

    private static void part(PoseStack pose, MultiBufferSource buffer, int light, Block material,
                             float x, float y, float z, float w, float h, float d) {
        pose.pushPose();
        pose.translate(x, y, z);
        pose.scale(w, h, d);
        Minecraft.getInstance().getBlockRenderer().renderSingleBlock(material.defaultBlockState(), pose, buffer, light, OverlayTexture.NO_OVERLAY);
        pose.popPose();
    }

    private abstract static class ModelRenderer<T extends Entity> extends EntityRenderer<T> {
        ModelRenderer(EntityRendererProvider.Context context) { super(context); }
        @Override public ResourceLocation getTextureLocation(T entity) {
            return ResourceLocation.withDefaultNamespace("textures/atlas/blocks.png");
        }
    }

    private static final class PilotRenderer extends ModelRenderer<Martians.Pilot> {
        PilotRenderer(EntityRendererProvider.Context context) { super(context); shadowRadius = .35f; }
        @Override public void render(Martians.Pilot e, float yaw, float delta, PoseStack p, MultiBufferSource b, int light) {
            float time = e.tickCount + delta;
            float stride = Math.min(1, (float)e.getDeltaMovement().horizontalDistance() * 9);
            p.pushPose();
            p.mulPose(Axis.YP.rotationDegrees(-yaw));
            p.translate(0, .024 * Mth.sin(time * .27f), 0);
            for (int i=0;i<5;i++) {
                float w=.29f-i*.016f;
                part(p,b,light,i%2==0 ? Blocks.TERRACOTTA : Blocks.BROWN_TERRACOTTA,-w,.16f+i*.18f,-.15f,2*w,.19f,.40f);
            }
            part(p,b,light,Blocks.RED_TERRACOTTA,-.34f,.93f,-.24f,.68f,.54f,.58f);
            part(p,b,light,Blocks.POLISHED_BLACKSTONE,-.24f,1.00f,.32f,.48f,.38f,.095f);
            part(p,b,LightTexture.FULL_BRIGHT,Blocks.LIME_CONCRETE,-.18f,1.19f,.408f,.17f,.13f,.045f);
            part(p,b,LightTexture.FULL_BRIGHT,Blocks.LIGHT_BLUE_CONCRETE,.01f,1.19f,.408f,.17f,.13f,.045f);
            part(p,b,LightTexture.FULL_BRIGHT,Blocks.RED_CONCRETE,-.10f,1.05f,.408f,.20f,.11f,.045f);
            for (int sign : new int[]{-1,1}) {
                p.pushPose();
                p.translate(sign*.39f, 1.22f, 0);
                p.mulPose(Axis.XP.rotationDegrees(sign * (Mth.sin(time*.46f)*stride*35+Mth.sin(time*.20f)*6)));
                p.mulPose(Axis.ZP.rotationDegrees(sign*13));
                part(p,b,light,Blocks.RED_TERRACOTTA,-.19f,-.08f,-.22f,.38f,.31f,.49f);
                part(p,b,light,Blocks.BROWN_TERRACOTTA,-.095f,-.67f,-.09f,.19f,.64f,.19f);
                for(int i=0;i<3;i++) part(p,b,light,Blocks.TERRACOTTA,-.13f+i*.086f,-.79f,.015f,.057f,.15f,.23f);
                p.popPose();
            }
            p.popPose();
            super.render(e,yaw,delta,p,b,light);
        }
    }

    private static final class MachineRenderer extends ModelRenderer<Martians.Machine> {
        private final boolean tripod;
        MachineRenderer(EntityRendererProvider.Context context, boolean tripod) {
            super(context);
            this.tripod = tripod;
            shadowRadius = tripod ? 1.15f : 1.7f;
        }
        @Override public void render(Martians.Machine e, float yaw, float delta, PoseStack p, MultiBufferSource b, int light) {
            float t=e.tickCount+delta;
            p.pushPose();
            p.mulPose(Axis.YP.rotationDegrees(180-yaw));
            if (tripod) {
                for(int i=0;i<3;i++) {
                    p.pushPose();
                    p.mulPose(Axis.YP.rotationDegrees(i*120));
                    p.translate(0,7.9,1.05);
                    p.mulPose(Axis.XP.rotationDegrees(12+9*Mth.sin(t*.30f+i*2.094f)));
                    part(p,b,light,Blocks.DEEPSLATE_TILES,-.14f,-4.2f,-.14f,.28f,4.2f,.28f);
                    p.translate(0,-4.1,0);
                    p.mulPose(Axis.XP.rotationDegrees(-16+12*Mth.sin(t*.30f+i*2.094f+.5f)));
                    part(p,b,light,Blocks.POLISHED_BLACKSTONE,-.10f,-3.9f,-.10f,.20f,3.9f,.20f);
                    part(p,b,light,Blocks.DEEPSLATE_TILES,-.31f,-3.9f,-.27f,.62f,.20f,.54f);
                    p.popPose();
                }
                p.translate(0,8.0,0);
            } else {
                p.translate(0, Mth.sin(t*.13f)*.15f, 0);
                p.mulPose(Axis.ZP.rotationDegrees(Mth.sin(t*.10f)*4));
                p.mulPose(Axis.XP.rotationDegrees(Mth.cos(t*.08f)*2.5f));
            }
            Block metal=tripod ? Blocks.WAXED_OXIDIZED_COPPER : Blocks.WAXED_COPPER_BLOCK;
            for(int i=-12;i<=12;i++) {
                float u=Math.abs(i)/12f;
                float front=-2.88f+2.10f*u, back=2.9f-3.1f*u*u;
                float y=.49f-.96f*u*u;
                part(p,b,Math.abs(i)==12 ? LightTexture.FULL_BRIGHT : light,Math.abs(i)==12 ? Blocks.LIME_CONCRETE : metal,
                        i*.265f-.133f,y,front,.267f,.34f+.27f*(1-u),back-front);
            }
            part(p,b,light,Blocks.WAXED_EXPOSED_CUT_COPPER,-1.15f,-.15f,-1.63f,2.3f,.56f,3.0f);
            part(p,b,LightTexture.FULL_BRIGHT,tripod ? Blocks.SHROOMLIGHT : Blocks.LIME_CONCRETE,-.93f,.97f,-2.65f,1.86f,.23f,.69f);
            part(p,b,LightTexture.FULL_BRIGHT,Blocks.LIME_STAINED_GLASS,-.72f,1.19f,-2.54f,1.44f,.11f,.51f);
            if(!tripod) {
                p.translate(0,.88,.27);
                p.mulPose(Axis.XP.rotationDegrees(-13+Mth.sin(t*.12f)*6));
                part(p,b,light,Blocks.WAXED_EXPOSED_CUT_COPPER,-.14f,0,-.13f,.28f,1.42f,.26f);
                p.translate(0,1.39,0);
                p.mulPose(Axis.XP.rotationDegrees(-32));
                part(p,b,light,metal,-.12f,-.03f,-.13f,.24f,.63f,.26f);
                part(p,b,light,metal,-.43f,.43f,-.61f,.86f,.28f,.82f);
                part(p,b,LightTexture.FULL_BRIGHT,Blocks.SHROOMLIGHT,-.29f,.34f,-.50f,.58f,.12f,.63f);
            }
            p.popPose();
            super.render(e,yaw,delta,p,b,light);
        }
    }
}
