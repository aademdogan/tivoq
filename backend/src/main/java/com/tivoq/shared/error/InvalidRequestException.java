package com.tivoq.shared.error;

/** Bean Validation dışında kalan istek doğrulama hataları (ör. izin verilmeyen sıralama alanı). */
public class InvalidRequestException extends TivoqException {

    public InvalidRequestException(String message) {
        super(ErrorCode.VALIDATION_FAILED, message);
    }
}
