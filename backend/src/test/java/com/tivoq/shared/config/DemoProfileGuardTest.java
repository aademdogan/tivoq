package com.tivoq.shared.config;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.runner.ApplicationContextRunner;

class DemoProfileGuardTest {

    private final ApplicationContextRunner runner = new ApplicationContextRunner().withUserConfiguration(DemoProfileGuard.class);

    @Test
    void refusesDemoDataInProduction() {
        runner.withPropertyValues("spring.profiles.active=prod,demo")
                .run(ctx -> assertThat(ctx).hasFailed());
    }

    @Test
    void allowsDemoInDevelopment() {
        runner.withPropertyValues("spring.profiles.active=dev,demo")
                .run(ctx -> assertThat(ctx).hasNotFailed());
    }
}
