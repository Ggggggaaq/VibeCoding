package com.vibecoding.tour.dto;

import java.util.List;

public record TouristSpotPageResponse(
        List<TouristSpotResponse> content,
        long totalElements,
        int totalPages,
        int page,
        int size
) {
}
