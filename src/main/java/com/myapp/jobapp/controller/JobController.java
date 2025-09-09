
package com.myapp.jobapp.controller;

import com.myapp.jobapp.model.JobPost;
import com.myapp.jobapp.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@Controller
public class JobController {

    @Autowired
    private JobService service;

    @GetMapping("/addjob")
    public String addJobPage() {
        return "addjob";
    }

    @GetMapping("/viewalljobs")
    public String viewAllJobs(Model model) {
        List<JobPost> jobs = service.getAllJobs();
        model.addAttribute("jobPosts", jobs);
        return "viewalljobs";
    }

    @PostMapping("/addjob")
    public String addNewJob(@ModelAttribute JobPost jobPost) {
        service.addJob(jobPost);
        return "success";
    }

    @GetMapping("/home")
    public String home() {
        return "home";
    }

//    @GetMapping("/viewalljobs")
//    public String viewJobs(Model m) {
//        List<JobPost> jobs = service.getAllJobs();
//        m.addAttribute("jobPosts", jobs);
//        return "viewalljobs";
//    }

    @GetMapping("/editjob/{id}")
    public String editJobPage(@PathVariable int id, Model model) {
        JobPost job = service.getJobById(id);
        model.addAttribute("jobPost", job);
        return "editjob";
    }

    @PostMapping("/updatejob")
    public String updateJob(@ModelAttribute JobPost jobPost) {
        service.updateJob(jobPost);
        return "redirect:/viewalljobs";
    }

    @GetMapping("/deletejob/{id}")
    public String deleteJob(@PathVariable int id) {
        service.deleteJobById(id);
        return "redirect:/viewalljobs";
    }
}