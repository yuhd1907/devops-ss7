package com.quickbite.cart;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/cart")
public class CartController {
    @GetMapping
    public Map<String, String> getCart() {
        return Map.of("service", "cart-service", "status", "running");
    }
}
