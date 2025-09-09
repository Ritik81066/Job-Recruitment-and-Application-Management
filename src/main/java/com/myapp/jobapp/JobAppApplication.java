package com.myapp.jobapp;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration;

@SpringBootApplication
public class JobAppApplication {
    public static void main(String[] args) {
        SpringApplication.run(JobAppApplication.class, args);
    }
}
