package dev.wotw;

import me.fzzyhmstrs.fzzy_config.api.ConfigApiJava;
import me.fzzyhmstrs.fzzy_config.api.RegisterType;
import me.fzzyhmstrs.fzzy_config.config.Config;
import net.minecraft.resources.ResourceLocation;

/** Loaded only on clients that have Fzzy Config installed. */
public final class FzzyStoryOptions extends Config {
    private static FzzyStoryOptions instance;
    public boolean showPlannedStories = true;

    public FzzyStoryOptions() {
        super(ResourceLocation.fromNamespaceAndPath(Worlds.ID, "story_menu"));
    }

    static void register() {
        instance = ConfigApiJava.registerAndLoadConfig(FzzyStoryOptions::new, RegisterType.CLIENT);
    }

    static boolean showPlanned() {
        return instance == null || instance.showPlannedStories;
    }

    static void open() {
        ConfigApiJava.INSTANCE.openScreen("wotw.story_menu");
    }
}
