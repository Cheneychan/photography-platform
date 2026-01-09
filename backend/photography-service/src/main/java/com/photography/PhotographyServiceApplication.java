package com.photography;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.photography.mapper")
public class PhotographyServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(PhotographyServiceApplication.class, args);
    }
}
