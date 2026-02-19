package com.vibecoding.tour.service;

import com.vibecoding.tour.dto.TouristSpotPageResponse;
import com.vibecoding.tour.dto.TouristSpotResponse;
import com.vibecoding.tour.entity.TouristSpot;
import com.vibecoding.tour.repository.TouristSpotRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TouristSpotService {

    private final TouristSpotRepository touristSpotRepository;

    public TouristSpotService(TouristSpotRepository touristSpotRepository) {
        this.touristSpotRepository = touristSpotRepository;
    }

    public TouristSpotPageResponse search(String region, String category, String keyword, int page, int size) {
        int resolvedSize = Math.min(Math.max(size, 1), 30);
        Pageable pageable = PageRequest.of(Math.max(page, 0), resolvedSize,
                Sort.by(Sort.Order.desc("rating"), Sort.Order.desc("reviewCount")));

        Page<TouristSpot> result = touristSpotRepository
                .findByRegionContainingIgnoreCaseAndCategoryContainingIgnoreCaseAndNameContainingIgnoreCase(
                        safe(region), safe(category), safe(keyword), pageable);

        List<TouristSpotResponse> content = result.stream()
                .map(this::mapToResponse)
                .toList();

        return new TouristSpotPageResponse(content, result.getTotalElements(), result.getTotalPages(), result.getNumber(), result.getSize());
    }

    private String safe(String text) {
        return text == null ? "" : text.trim();
    }

    private TouristSpotResponse mapToResponse(TouristSpot spot) {
        return new TouristSpotResponse(
                spot.getId(),
                spot.getName(),
                spot.getRegion(),
                spot.getCity(),
                spot.getRating(),
                spot.getReviewCount(),
                spot.getShortDescription(),
                spot.getImageUrl(),
                spot.getAddress(),
                spot.getCategory(),
                spot.getSourceUrl()
        );
    }
}
