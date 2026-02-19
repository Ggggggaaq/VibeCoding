package com.vibecoding.tour.repository;

import com.vibecoding.tour.entity.TouristSpot;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TouristSpotRepository extends JpaRepository<TouristSpot, Long> {

    Page<TouristSpot> findByRegionContainingIgnoreCaseAndCategoryContainingIgnoreCaseAndNameContainingIgnoreCase(
            String region,
            String category,
            String name,
            Pageable pageable
    );
}
