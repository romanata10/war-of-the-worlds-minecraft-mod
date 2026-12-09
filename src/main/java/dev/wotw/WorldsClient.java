package dev.wotw;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.client.gui.screens.worldselection.CreateWorldScreen;
import net.minecraft.network.chat.Component;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.ModContainer;
import net.neoforged.fml.ModList;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.event.lifecycle.FMLClientSetupEvent;
import net.neoforged.neoforge.client.event.ScreenEvent;
import net.neoforged.neoforge.client.gui.ConfigurationScreen;
import net.neoforged.neoforge.client.gui.IConfigScreenFactory;
import net.neoforged.neoforge.common.NeoForge;

@Mod(value = Worlds.ID, dist = Dist.CLIENT)
public final class WorldsClient {
    private static final String FZZY = "fzzy_config";

    public WorldsClient(ModContainer container, IEventBus bus) {
        bus.addListener(MartianRenderers::register);
        if (ModList.get().isLoaded(FZZY)) {
            bus.<FMLClientSetupEvent>addListener(event -> event.enqueueWork(FzzyStoryOptions::register));
        }
        container.registerExtensionPoint(IConfigScreenFactory.class, ConfigurationScreen::new);
        NeoForge.EVENT_BUS.addListener(this::addStoryButton);
    }

    private void addStoryButton(ScreenEvent.Init.Post event) {
        if (!(event.getScreen() instanceof CreateWorldScreen parent)) return;
        boolean modern = parent.getUiState().getGameRules().getBoolean(Worlds.STORY_2005);
        boolean selected = parent.getUiState().getGameRules().getBoolean(Worlds.STORY);
        event.addListener(Button.builder(text(modern ? "selected2005" : selected ? "selected" : "choose"),
                button -> Minecraft.getInstance().setScreen(new StoryScreen(parent)))
                .bounds(parent.width / 2 - 100, parent.height - 48, 200, 20).build());
    }

    private static Component text(String key) {
        return Component.translatable("screen.wotw." + key);
    }

    private static final class StoryScreen extends Screen {
        private final CreateWorldScreen parent;
        private int panelX, panelY, panelWidth, panelBottom;
        StoryScreen(CreateWorldScreen parent) {
            super(text("choose"));
            this.parent = parent;
        }

        @Override protected void init() {
            int w = Math.min(width - 24, 310);
            int x = (width - w) / 2;
            int y = Math.max(42, height / 2 - 62);
            panelX = x;
            panelY = y;
            panelWidth = w;
            addChoice(x, y, w, "sandbox", false, true);
            addChoice(x, y + 23, w, "1953", true, true);
            boolean hasFzzy = ModList.get().isLoaded(FZZY);
            boolean showPlanned = !hasFzzy || FzzyStoryOptions.showPlanned();
            addChoice(x, y + 46, w, "2005", false, true);
            if (showPlanned) {
                addChoice(x, y + 69, w, "wayne", false, false);
                addChoice(x, y + 92, w, "wells", false, false);
            }
            int footer = y + (showPlanned ? 115 : 69);
            panelBottom = footer + 27;
            int backWidth = hasFzzy ? w / 2 - 2 : w;
            addRenderableWidget(Button.builder(Component.translatable("gui.back"), button -> onClose())
                    .bounds(x, footer, backWidth, 20).build());
            if (hasFzzy) {
                addRenderableWidget(Button.builder(text("options"), button -> FzzyStoryOptions.open())
                        .bounds(x + backWidth + 4, footer, w - backWidth - 4, 20).build());
            }
        }

        private void addChoice(int x, int y, int width, String label, boolean story, boolean available) {
            var widget = addRenderableWidget(Button.builder(text(label), button -> {
                parent.getUiState().getGameRules().getRule(Worlds.STORY).set(story, null);
                parent.getUiState().getGameRules().getRule(Worlds.STORY_2005).set(label.equals("2005"), null);
            onClose();
            }).bounds(x, y, width, 20).build());
            widget.active = available;
        }

        @Override public void render(GuiGraphics graphics, int mouseX, int mouseY, float partialTick) {
            renderBackground(graphics, mouseX, mouseY, partialTick);
            graphics.fill(panelX - 7, panelY - 36, panelX + panelWidth + 7, panelBottom, 0xF21A2224);
            graphics.fill(panelX - 7, panelY - 36, panelX + panelWidth + 7, panelY - 34, 0xFFC98356);
            graphics.drawString(font, text("campaign_label"), panelX, panelY - 27, 0xFFC98356, false);
            graphics.drawString(font, text("campaign_info"), panelX, panelY - 14, 0xFFD6DCD4, false);
            super.render(graphics, mouseX, mouseY, partialTick);
        }

        @Override public void onClose() { minecraft.setScreen(parent); }
    }
}
