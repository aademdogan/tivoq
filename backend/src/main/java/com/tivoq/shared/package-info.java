/**
 * Shared kernel: hata modeli, güvenlik, web altyapısı ve ortak konfigürasyon.
 *
 * <p>OPEN modüldür; tüm modüller alt paketlerini kullanabilir. Bu paket hiçbir iş modülüne
 * bağımlı olamaz ve iş kuralı içermez.
 */
@org.springframework.modulith.ApplicationModule(
        displayName = "Shared Kernel",
        type = org.springframework.modulith.ApplicationModule.Type.OPEN)
package com.tivoq.shared;
