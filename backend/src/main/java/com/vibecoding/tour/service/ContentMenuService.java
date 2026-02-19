package com.vibecoding.tour.service;

import com.vibecoding.tour.dto.ContentMenuResponse;
import com.vibecoding.tour.repository.ContentMenuRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ContentMenuService {

    private final ContentMenuRepository contentMenuRepository;

    public ContentMenuService(ContentMenuRepository contentMenuRepository) {
        this.contentMenuRepository = contentMenuRepository;
    }

    public List<ContentMenuResponse> findMenus() {
        return contentMenuRepository.findAllByOrderByDisplayOrderAsc()
                .stream()
                .map(menu -> new ContentMenuResponse(
                        menu.getId(),
                        menu.getMenuKey(),
                        menu.getLabel(),
                        menu.getDisplayOrder()
                ))
                .toList();
    }
}
