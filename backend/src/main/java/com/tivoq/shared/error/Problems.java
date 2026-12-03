package com.tivoq.shared.error;

import com.tivoq.shared.web.RequestIdFilter;
import org.springframework.http.ProblemDetail;

/** ProblemDetail üretimini tek noktada toplar: her hata gövdesi {@code code} ve {@code requestId} taşır. */
public final class Problems {

    public static final String CODE = "code";
    public static final String REQUEST_ID = "requestId";
    public static final String ERRORS = "errors";

    private Problems() {
    }

    public static ProblemDetail of(ErrorCode code, String detail) {
        ProblemDetail problem = ProblemDetail.forStatusAndDetail(code.status(), detail);
        return enrich(problem, code);
    }

    public static ProblemDetail enrich(ProblemDetail problem, ErrorCode code) {
        problem.setType(code.type());
        problem.setTitle(code.title());
        problem.setProperty(CODE, code.name());
        String requestId = RequestIdFilter.currentRequestId();
        if (requestId != null) {
            problem.setProperty(REQUEST_ID, requestId);
        }
        return problem;
    }
}
