package dev.venice.client;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.minecraft.client.KeyMapping;
import org.lwjgl.glfw.GLFW;

/**
 * Minimal client entry point for Venice Client.
 * Right Shift toggles the client-menu state. The visual menu is not implemented yet.
 */
public final class VeniceClient implements ClientModInitializer {
    private static KeyMapping menuKey;
    private static boolean menuOpen;

    @Override
    public void onInitializeClient() {
        menuKey = KeyBindingHelper.registerKeyBinding(new KeyMapping(
                "key.venice.open_menu",
                GLFW.GLFW_KEY_RIGHT_SHIFT,
                KeyMapping.Category.MISC
        ));

        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            while (menuKey.consumeClick()) {
                menuOpen = !menuOpen;
            }
        });
    }

    public static boolean isMenuOpen() {
        return menuOpen;
    }
}
