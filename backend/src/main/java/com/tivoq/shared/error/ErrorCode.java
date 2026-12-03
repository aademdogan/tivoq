package com.tivoq.shared.error;

import java.net.URI;
import java.util.Locale;
import org.springframework.http.HttpStatus;

/**
 * Makine tarafından okunabilir hata kodları. İstemci, değişebilecek {@code title}/{@code detail}
 * metinlerine değil bu koda göre davranır.
 */
public enum ErrorCode {

    VALIDATION_FAILED(HttpStatus.BAD_REQUEST, "İstek doğrulanamadı"),
    MALFORMED_REQUEST(HttpStatus.BAD_REQUEST, "İstek okunamadı"),
    UNAUTHORIZED(HttpStatus.UNAUTHORIZED, "Kimlik doğrulaması gerekli"),
    FORBIDDEN(HttpStatus.FORBIDDEN, "Bu işlem için yetkiniz yok"),
    RESOURCE_NOT_FOUND(HttpStatus.NOT_FOUND, "Kaynak bulunamadı"),
    METHOD_NOT_ALLOWED(HttpStatus.METHOD_NOT_ALLOWED, "HTTP metodu desteklenmiyor"),
    UNSUPPORTED_MEDIA_TYPE(HttpStatus.UNSUPPORTED_MEDIA_TYPE, "İçerik türü desteklenmiyor"),
    CONFLICT(HttpStatus.CONFLICT, "Kaynak güncel değil veya çakışma var"),
    RATE_LIMITED(HttpStatus.TOO_MANY_REQUESTS, "Çok fazla istek"),
    INTERNAL_ERROR(HttpStatus.INTERNAL_SERVER_ERROR, "Beklenmeyen bir hata oluştu");

    private final HttpStatus status;
    private final String title;

    ErrorCode(HttpStatus status, String title) {
        this.status = status;
        this.title = title;
    }

    public HttpStatus status() {
        return status;
    }

    public String title() {
        return title;
    }

    /** RFC 9457 {@code type} alanı; sahip olmadığımız bir alan adını iddia etmemek için URN. */
    public URI type() {
        return URI.create("urn:tivoq:error:" + name().toLowerCase(Locale.ROOT).replace('_', '-'));
    }

    /** Bir HTTP durumuna karşılık gelen en uygun genel kod. */
    public static ErrorCode fromStatus(int status) {
        return switch (status) {
            case 400 -> MALFORMED_REQUEST;
            case 401 -> UNAUTHORIZED;
            case 403 -> FORBIDDEN;
            case 404 -> RESOURCE_NOT_FOUND;
            case 405 -> METHOD_NOT_ALLOWED;
            case 409, 412 -> CONFLICT;
            case 415 -> UNSUPPORTED_MEDIA_TYPE;
            case 429 -> RATE_LIMITED;
            default -> status >= 500 ? INTERNAL_ERROR : MALFORMED_REQUEST;
        };
    }
}
