package com.myapp.jobapp.service;

import com.myapp.jobapp.model.User;
import com.myapp.jobapp.repo.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


import java.util.Optional;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public User validateUser(String email, String password) {
        Optional<User> user = userRepository.findByEmailAndPassword(email, password);
        if (user.isPresent()) {
            return user.get();
        } else {
            return null;  // Or throw a custom exception
        }
    }




    public User register(User user) {
        // Since there is no password encoder, the password will be stored in plain text.
        // This is not recommended for production.
        return userRepository.save(user);
    }



    // The login method is now removed as it will be handled by Spring Security
    // public Optional<User> login(String email, String rawPassword) {
    //      return userRepository.findByEmail(email)
    //                .filter(u -> passwordEncoder.matches(rawPassword, u.getPassword()));
    // }
}