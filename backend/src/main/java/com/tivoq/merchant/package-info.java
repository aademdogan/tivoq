/**
 * Mağaza ve satıcı yönetimi, mağaza adapter'ları (resmi API, affiliate, feed, manuel içe aktarma).
 *
 * <p>Modül sınırı: yalnızca bu kök paketteki public tipler diğer modüllere açıktır;
 * {@code internal}, {@code domain} ve {@code infrastructure} alt paketleri modül içidir.
 */
@org.springframework.modulith.ApplicationModule(displayName = "Merchant")
package com.tivoq.merchant;
