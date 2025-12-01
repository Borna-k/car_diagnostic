package org.example.car_diagnostic.controller;

import org.example.car_diagnostic.dto.LoginDto;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/user")
public class UserController {

    @PostMapping("/login")
    public ResponseEntity<Map<String, String>> login(@RequestBody LoginDto body) {
        return ResponseEntity.ok().build();
    }
}
