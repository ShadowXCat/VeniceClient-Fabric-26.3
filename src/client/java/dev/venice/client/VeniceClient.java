package dev.venice.client;

import net.fabricmc.api.ClientModInitializer;

/**
 * Minimal client entry point for Venice Client.
 * Kept intentionally free of optional client API calls until the target 26.3 API is verified.
 */
public final class VeniceClient implements ClientModInitializer {
    @Override
    public void onInitializeClient() {
        System.out.println("[Venice Client] Loaded for Minecraft 26.3.");
    }
}
