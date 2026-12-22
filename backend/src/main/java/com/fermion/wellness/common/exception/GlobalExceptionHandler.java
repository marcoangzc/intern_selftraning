package com.fermion.wellness.common.exception;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.dao.OptimisticLockingFailureException;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ProblemDetail;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.FieldError;
import org.springframework.validation.method.ParameterErrors;
import org.springframework.validation.method.ParameterValidationResult;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.method.annotation.HandlerMethodValidationException;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

/**
 * Turns exceptions thrown anywhere in a controller/service into a clean {@link ApiError} JSON.
 * Controllers and services just throw; they never build error responses themselves.
 *
 * <p>The parent class already catches every exception Spring MVC itself throws (bad JSON,
 * wrong parameter type, missing header, unknown URL, wrong method...) and picks the status.
 * We only override how the body is built, so those errors have the same shape as ours.
 */
@RestControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    /** @Valid failed on a request body (e.g. mood = 9). */
    @Override
    protected ResponseEntity<Object> handleMethodArgumentNotValid(MethodArgumentNotValidException ex,
            HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        Map<String, String> fieldErrors = new LinkedHashMap<>();
        ex.getBindingResult().getFieldErrors().forEach(fe -> addFieldError(fieldErrors, fe));
        return validationFailed(fieldErrors);
    }

    /**
     * A constraint directly on a controller parameter failed (e.g. ?days=0 or a blank header).
     * When a method has such constraints, Spring reports @Valid body errors here as well.
     */
    @Override
    protected ResponseEntity<Object> handleHandlerMethodValidationException(HandlerMethodValidationException ex,
            HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        Map<String, String> fieldErrors = new LinkedHashMap<>();
        for (ParameterValidationResult result : ex.getParameterValidationResults()) {
            if (result instanceof ParameterErrors body) {
                body.getFieldErrors().forEach(fe -> addFieldError(fieldErrors, fe));
            } else {
                String name = result.getMethodParameter().getParameterName();
                result.getResolvableErrors()
                        .forEach(error -> fieldErrors.putIfAbsent(name, error.getDefaultMessage()));
            }
        }
        return validationFailed(fieldErrors);
    }

    /** Every other Spring MVC exception ends up here with its status already decided. */
    @Override
    protected ResponseEntity<Object> handleExceptionInternal(Exception ex, Object body, HttpHeaders headers,
            HttpStatusCode status, WebRequest request) {
        ProblemDetail problem = body instanceof ProblemDetail p ? p
                : ex instanceof ErrorResponse response ? response.getBody() : null;
        String reason = reasonPhrase(status);
        String message = problem != null && problem.getDetail() != null ? problem.getDetail() : reason;
        return new ResponseEntity<>(ApiError.of(status.value(), reason, message), headers, status);
    }

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<Object> handleNotFound(ResourceNotFoundException ex) {
        return error(HttpStatus.NOT_FOUND, ex.getMessage());
    }

    @ExceptionHandler(BusinessRuleException.class)
    public ResponseEntity<Object> handleBusinessRule(BusinessRuleException ex) {
        return error(HttpStatus.CONFLICT, ex.getMessage());
    }

    /** Two requests changed the same row at the same time (see @Version); the slower one lost. */
    @ExceptionHandler(OptimisticLockingFailureException.class)
    public ResponseEntity<Object> handleConcurrentUpdate(OptimisticLockingFailureException ex) {
        return error(HttpStatus.CONFLICT, "Someone else just changed this record. Reload and try again");
    }

    /** Anything we did not expect: log the details for us, never send them to the client. */
    @ExceptionHandler(Exception.class)
    public ResponseEntity<Object> handleUnexpected(Exception ex) {
        log.error("Unhandled exception", ex);
        return error(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong on the server");
    }

    private static void addFieldError(Map<String, String> fieldErrors, FieldError error) {
        fieldErrors.putIfAbsent(error.getField(), error.getDefaultMessage());
    }

    private static ResponseEntity<Object> validationFailed(Map<String, String> fieldErrors) {
        return ResponseEntity.badRequest()
                .body(new ApiError(400, "Bad Request", "Validation failed", fieldErrors, Instant.now()));
    }

    private static ResponseEntity<Object> error(HttpStatus status, String message) {
        return ResponseEntity.status(status).body(ApiError.of(status.value(), status.getReasonPhrase(), message));
    }

    private static String reasonPhrase(HttpStatusCode status) {
        HttpStatus known = HttpStatus.resolve(status.value());
        return known != null ? known.getReasonPhrase() : "Error";
    }
}
