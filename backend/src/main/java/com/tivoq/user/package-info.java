/**
 * Kullanıcı ve hesap yönetimi: kayıt, kimlik doğrulama, roller. Diğer modüller yalnızca kullanıcı kimliğini (UUID) tutar.
 *
 * <p>Modül sınırı: yalnızca bu kök paketteki public tipler diğer modüllere açıktır;
 * {@code internal}, {@code domain} ve {@code infrastructure} alt paketleri modül içidir.
 */
@org.springframework.modulith.ApplicationModule(displayName = "User")
package com.tivoq.user;
