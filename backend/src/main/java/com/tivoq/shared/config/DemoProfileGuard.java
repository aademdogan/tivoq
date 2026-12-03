package com.tivoq.shared.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

/**
 * Demo verisi (doğrulanmamış, {@code demo-seed}) üretim ortamına asla yüklenmez: {@code prod} ve {@code demo}
 * profilleri birlikte etkinse uygulama açılmaz.
 */
@Configuration(proxyBeanMethods = false)
@Profile("prod & demo")
class DemoProfileGuard {

    DemoProfileGuard() {
        throw new IllegalStateException("'demo' profili 'prod' ile birlikte kullanılamaz: demo katalog verisi üretime yüklenmez.");
    }
}
