package com.longtrails;

import org.springframework.boot.SpringApplication;

public class TestLongTrailsApplication {

  public static void main(String[] args) {
    SpringApplication.from(LongTrailsApplication::main)
        .with(TestcontainersConfiguration.class)
        .run(args);
  }
}
