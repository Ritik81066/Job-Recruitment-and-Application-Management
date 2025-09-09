package com.myapp.jobapp.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.Arrays;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
public class JobPost {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int postId;
    private String postProfile;
    private String postDesc;
    private Integer reqExperience;
    @Column(name = "post_tech_stack", columnDefinition = "TEXT")
    private String postTechStack;

    // A getter method to return the tech stack as a List of strings
    public List<String> getPostTechStackAsList() {
        if (this.postTechStack != null && !this.postTechStack.isEmpty()) {
            return Arrays.asList(this.postTechStack.split(","));
        }
        return List.of();
    }
}