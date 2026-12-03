/**
 * Mağaza tekliflerinin katalog ürünleriyle eşleştirilmesi; güven skoru, varyant çelişki reddi, manuel onay kuyruğu.
 *
 * <p>Modül sınırı: yalnızca bu kök paketteki public tipler diğer modüllere açıktır;
 * {@code internal}, {@code domain} ve {@code infrastructure} alt paketleri modül içidir.
 */
@org.springframework.modulith.ApplicationModule(displayName = "Product Matching")
package com.tivoq.productmatching;
