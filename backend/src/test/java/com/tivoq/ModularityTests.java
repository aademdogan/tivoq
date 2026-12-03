package com.tivoq;

import org.junit.jupiter.api.Test;
import org.springframework.modulith.core.ApplicationModules;

/**
 * Modül sınırlarını doğrular: döngüsel bağımlılık yok, başka modülün iç paketlerine erişim yok.
 * Bu test kırılırsa mimari ihlal vardır; testi gevşetmek yerine bağımlılığı düzeltin.
 */
class ModularityTests {

    private final ApplicationModules modules = ApplicationModules.of(TivoqApplication.class);

    @Test
    void moduleBoundariesAreRespected() {
        modules.verify();
    }
}
