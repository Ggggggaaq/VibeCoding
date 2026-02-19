package com.vibecoding.tour.dto;

public record TouristSpotResponse(
        Long id,
        String name,
        String region,
        String city,
        Double rating,
        Integer reviewCount,
        String shortDescription,
        String imageUrl,
        String address,
        String category,
        String sourceUrl
) {
}
