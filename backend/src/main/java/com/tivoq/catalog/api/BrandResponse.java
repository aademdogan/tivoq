package com.tivoq.catalog.api;

import java.util.UUID;

public record BrandResponse(UUID id, String name, String slug) {
}
