package com.tivoq.shared.error;

import jakarta.validation.ConstraintViolationException;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.TypeMismatchException;
import org.springframework.dao.OptimisticLockingFailureException;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ProblemDetail;
import org.springframework.http.ResponseEntity;
import org.springframework.lang.Nullable;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

/**
 * Tüm hataları RFC 9457 ProblemDetail gövdesine çevirir.
 *
 * <p>Beklenmeyen hatalarda iç detay (stack trace, SQL, sınıf adı) istemciye sızdırılmaz; yalnızca
 * {@code requestId} ile log kaydına ulaşılabilir.
 */
@RestControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    public record FieldViolation(String field, String message) {
    }

    @ExceptionHandler(TivoqException.class)
    ResponseEntity<ProblemDetail> handleTivoq(TivoqException ex) {
        ErrorCode code = ex.errorCode();
        if (code.status().is5xxServerError()) {
            log.error("İş hatası: {}", ex.getMessage(), ex);
        } else {
            log.debug("İş hatası: {} - {}", code, ex.getMessage());
        }
        return ResponseEntity.status(code.status()).body(Problems.of(code, ex.getMessage()));
    }

    @ExceptionHandler(ConstraintViolationException.class)
    ResponseEntity<ProblemDetail> handleConstraintViolation(ConstraintViolationException ex) {
        List<FieldViolation> violations = ex.getConstraintViolations().stream()
                .map(v -> new FieldViolation(lastNode(v.getPropertyPath().toString()), v.getMessage()))
                .toList();
        ProblemDetail problem = Problems.of(ErrorCode.VALIDATION_FAILED, "Bir veya daha fazla parametre geçersiz.");
        problem.setProperty(Problems.ERRORS, violations);
        return ResponseEntity.badRequest().body(problem);
    }

    @ExceptionHandler(OptimisticLockingFailureException.class)
    ResponseEntity<ProblemDetail> handleOptimisticLock(OptimisticLockingFailureException ex) {
        log.debug("Optimistic lock çakışması", ex);
        return ResponseEntity.status(ErrorCode.CONFLICT.status())
                .body(Problems.of(ErrorCode.CONFLICT, "Kayıt başka bir işlem tarafından değiştirildi. Lütfen yenileyip tekrar deneyin."));
    }

    @ExceptionHandler(Exception.class)
    ResponseEntity<ProblemDetail> handleUnexpected(Exception ex) {
        log.error("Beklenmeyen hata", ex);
        return ResponseEntity.internalServerError()
                .body(Problems.of(ErrorCode.INTERNAL_ERROR, "Beklenmeyen bir hata oluştu. Sorun devam ederse istek kimliğiyle bize ulaşın."));
    }

    @Override
    protected ResponseEntity<Object> handleMethodArgumentNotValid(
            MethodArgumentNotValidException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        List<FieldViolation> violations = ex.getBindingResult().getFieldErrors().stream()
                .map(fe -> new FieldViolation(fe.getField(), fe.getDefaultMessage()))
                .toList();
        ProblemDetail problem = Problems.of(ErrorCode.VALIDATION_FAILED, "Bir veya daha fazla alan geçersiz.");
        problem.setProperty(Problems.ERRORS, violations);
        return ResponseEntity.badRequest().headers(headers).body(problem);
    }

    /** Yanlış türde/izin verilmeyen parametre değeri (ör. category=GRAFIK): hangi parametrenin hatalı olduğunu söyler. */
    @Override
    protected ResponseEntity<Object> handleTypeMismatch(
            TypeMismatchException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        String name = ex instanceof MethodArgumentTypeMismatchException m ? m.getName() : ex.getPropertyName();
        ProblemDetail problem = Problems.of(ErrorCode.VALIDATION_FAILED, "Geçersiz parametre değeri.");
        problem.setProperty(Problems.ERRORS, List.of(new FieldViolation(name, "Geçersiz değer: " + ex.getValue())));
        return ResponseEntity.badRequest().headers(headers).body(problem);
    }

    /**
     * Spring MVC'nin standart istisnaları (404, 405, 415, okunamayan gövde...) için üretilen
     * ProblemDetail'i Tivoq formatına zenginleştirir.
     */
    @Override
    protected ResponseEntity<Object> handleExceptionInternal(
            Exception ex, @Nullable Object body, HttpHeaders headers, HttpStatusCode statusCode, WebRequest request) {
        ErrorCode code = ErrorCode.fromStatus(statusCode.value());
        ProblemDetail problem;
        if (body instanceof ProblemDetail existing) {
            problem = existing;
            // Spring'in varsayılan detail metinleri iç ayrıntı (ör. Jackson mesajı) içerebilir.
            if (statusCode.value() == 400) {
                problem.setDetail("İstek gövdesi veya parametreleri okunamadı.");
            }
        } else {
            problem = ProblemDetail.forStatusAndDetail(statusCode, code.title());
        }
        Problems.enrich(problem, code);
        return super.handleExceptionInternal(ex, problem, headers, statusCode, request);
    }

    private static String lastNode(String path) {
        int idx = path.lastIndexOf('.');
        return idx >= 0 ? path.substring(idx + 1) : path;
    }
}
