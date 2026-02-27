package com.poly.asm.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import com.poly.asm.daos.UserRepository;
import com.poly.asm.entitys.User;

@RestController
public class PasswordMigrationController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/migrate-passwords")
    public String migratePasswords() {
        List<User> users = userRepository.findAll();
        for (User user : users) {
            if (user.getProvider() == null && !user.getPassword().startsWith("$2a$")) {
                user.setPassword(passwordEncoder.encode(user.getPassword()));
                userRepository.save(user);
            }
        }
        return "Password migration completed!";
    }

    @GetMapping("/reset-passwords")
    public String resetPasswords() {
        // Reset admin password: 123456
        User admin = userRepository.findByUsername("admin");
        if (admin != null) {
            admin.setPassword(passwordEncoder.encode("123456"));
            admin.setActive(true);
            userRepository.save(admin);
        }

        // Reset staff1 password: password123
        User staff1 = userRepository.findByUsername("staff1");
        if (staff1 != null) {
            staff1.setPassword(passwordEncoder.encode("password123"));
            staff1.setActive(true);
            userRepository.save(staff1);
        }

        return "Passwords reset successfully!<br>" +
               "Admin: username=admin, password=123456<br>" +
               "Staff1: username=staff1, password=password123";
    }
}
