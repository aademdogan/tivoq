/**
 * Donanım uyumluluk motoru: saf, durumsuz kurallar; eksik veri asla uyumlu kabul edilmez (UNKNOWN).
 *
 * <p>Modül sınırı: yalnızca bu kök paketteki public tipler diğer modüllere açıktır;
 * {@code internal}, {@code domain} ve {@code infrastructure} alt paketleri modül içidir.
 */
@org.springframework.modulith.ApplicationModule(displayName = "Compatibility")
package com.tivoq.compatibility;
