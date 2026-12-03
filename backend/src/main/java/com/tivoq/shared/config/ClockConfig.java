package com.tivoq.shared.config;

import java.time.Clock;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/** Tüm zaman hesapları enjekte edilen UTC saatinden yapılır (fiyat tazeliği testlerde kontrol edilebilir). */
@Configuration
public class ClockConfig {

    @Bean
    Clock clock() {
        return Clock.systemUTC();
    }
}
