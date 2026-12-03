package com.tivoq.shared.error;

/**
 * Tüm beklenen (iş) hatalarının kökü. Mesaj kullanıcıya gösterilebilir olmalıdır; hassas veri içermez.
 */
public abstract class TivoqException extends RuntimeException {

    private final ErrorCode errorCode;

    protected TivoqException(ErrorCode errorCode, String message) {
        super(message);
        this.errorCode = errorCode;
    }

    protected TivoqException(ErrorCode errorCode, String message, Throwable cause) {
        super(message, cause);
        this.errorCode = errorCode;
    }

    public ErrorCode errorCode() {
        return errorCode;
    }
}
