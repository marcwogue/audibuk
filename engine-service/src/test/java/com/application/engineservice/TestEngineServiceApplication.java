package com.application.engineservice;

import org.springframework.boot.SpringApplication;

public class TestEngineServiceApplication {

    public static void main(String[] args) {
        SpringApplication.from(EngineServiceApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
