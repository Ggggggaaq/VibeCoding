package com.vibecoding.tour.repository;

import com.vibecoding.tour.entity.ContentMenu;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ContentMenuRepository extends JpaRepository<ContentMenu, Long> {
    List<ContentMenu> findAllByOrderByDisplayOrderAsc();
}
