/**
 * Fiyat gözlemleri, güncel fiyat, fiyat geçmişi ve tazelik (stale) hesabı.
 *
 * <p>Modül sınırı: yalnızca bu kök paketteki public tipler diğer modüllere açıktır;
 * {@code internal}, {@code domain} ve {@code infrastructure} alt paketleri modül içidir.
 */
@org.springframework.modulith.ApplicationModule(displayName = "Pricing")
package com.tivoq.pricing;
