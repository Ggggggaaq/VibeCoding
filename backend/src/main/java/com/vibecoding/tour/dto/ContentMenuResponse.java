package com.vibecoding.tour.dto;

public record ContentMenuResponse(
        Long id,
        String menuKey,
        String label,
        Integer displayOrder
) {
}
