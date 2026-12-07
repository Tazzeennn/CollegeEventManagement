package com.college.eventmanagement;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;

@ServletComponentScan
@SpringBootApplication
public class CollegeEventManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(CollegeEventManagementApplication.class, args);
    }
}