package com.fermion.wellness.common.exception;

/**
 * Thrown when a request is valid in shape but breaks a business rule
 * (for example: a second mood check-in on the same day). Mapped to HTTP 409.
 */
public class BusinessRuleException extends RuntimeException {

    public BusinessRuleException(String message) {
        super(message);
    }
}
