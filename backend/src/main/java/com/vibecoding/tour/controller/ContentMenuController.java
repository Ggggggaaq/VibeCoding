package com.vibecoding.tour.controller;

import com.vibecoding.tour.dto.ContentMenuResponse;
import com.vibecoding.tour.service.ContentMenuService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/menus")
public class ContentMenuController {

    private final ContentMenuService contentMenuService;

    public ContentMenuController(ContentMenuService contentMenuService) {
        this.contentMenuService = contentMenuService;
    }

    @GetMapping
    public List<ContentMenuResponse> getMenus() {
        return contentMenuService.findMenus();
    }
}
