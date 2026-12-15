package dev.venice.client;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper;
import net.minecraft.client.Minecraft;
import net.minecraft.client.KeyMapping;
import net.minecraft.network.chat.Component;
import net.minecraft.ChatFormatting;
import org.lwjgl.glfw.GLFW;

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
                sendStatus(client);
            }
        });
    }

    private static void sendStatus(Minecraft client) {
        if (client.player == null) return;

        Component message = Component.literal("[Venice] ")
                .withStyle(ChatFormatting.DARK_RED, ChatFormatting.BOLD)
                .append(Component.literal(menuOpen ? "Меню клиента включено" : "Меню клиента выключено")
                        .withStyle(ChatFormatting.GRAY));
        client.player.displayClientMessage(message, false);
    }

    public static boolean isMenuOpen() {
        return menuOpen;
    }
}
