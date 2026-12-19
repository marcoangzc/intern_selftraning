package com.fermion.wellness.common.config;

import java.time.Clock;
import java.time.ZoneId;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Application-wide beans.
 *
 * <p>We inject a {@link Clock} instead of calling {@code LocalDate.now()} directly,
 * so unit tests can pin "today" to a fixed date.
 */
@Configuration
public class AppConfig {

    @Bean
    public Clock clock() {
        return Clock.system(ZoneId.of("Asia/Kuala_Lumpur"));
    }
}
