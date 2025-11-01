package com.fricho.GTS.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class InitController {

    @GetMapping("/test")
    @ResponseBody
    public String testEndpoint(){
        return "Hello there";
    }
}

