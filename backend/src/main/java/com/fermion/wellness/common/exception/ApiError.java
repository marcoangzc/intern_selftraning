package com.fermion.wellness.common.exception;

import java.time.Instant;
import java.util.Map;

/**
 * The single JSON error shape every endpoint returns, so clients (Flutter, React)
 * can parse errors the same way everywhere.
 *
 * @param fieldErrors field name -> message, only filled for validation errors
 */
public record ApiError(int status, String error, String message, Map<String, String> fieldErrors, Instant timestamp) {

    public static ApiError of(int status, String error, String message) {
        return new ApiError(status, error, message, Map.of(), Instant.now());
    }
}
